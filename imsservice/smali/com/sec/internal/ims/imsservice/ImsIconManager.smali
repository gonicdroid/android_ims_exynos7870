.class public Lcom/sec/internal/ims/imsservice/ImsIconManager;
.super Ljava/lang/Object;
.source "ImsIconManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;,
        Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;
    }
.end annotation


# static fields
.field public static final DEFAULT_VOLTE_REGI_ICON_ID:Ljava/lang/String; = "stat_notify_volte_service_avaliable"

.field private static final DUAL_IMS_NO_CTC_VOLTE_ICON_NAME:Ljava/lang/String; = "stat_sys_phone_no_volte_chn_hd"

.field private static final INTENT_ACTION_CONFIGURATION_CHANGED:Ljava/lang/String; = "android.intent.action.CONFIGURATION_CHANGED"

.field private static final INTENT_ACTION_SILENT_REDIAL:Ljava/lang/String; = "android.intent.action.PHONE_NEED_SILENT_REDIAL"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MDEC_SD_ICON:Ljava/lang/String; = "stat_sys_phone_call_skt"

.field private static final NOTIFICATION_BUILDER__ID:I = -0x6687

.field private static final NO_CTC_VOLTE_ICON_NAME:Ljava/lang/String; = "stat_sys_phone_no_volte_chn_ctc"

.field private static final PRIMARY_CHANNEL:Ljava/lang/String; = "imsicon_channel"

.field private static final RCS_ICON_DESCRIPTION:Ljava/lang/String; = "RCS"

.field private static final RCS_ICON_NAME:Ljava/lang/String; = "stat_notify_rcs_service_avaliable"

.field private static final RCS_ICON_NAME_CMCC:Ljava/lang/String; = "stat_notify_rcs"

.field private static final RCS_ICON_NAME_DUAL:[Ljava/lang/String;

.field private static final RCS_ICON_SLOT:Ljava/lang/String; = "com.samsung.rcs"

.field private static final VOLTE_ICON_SLOT_HEAD:Ljava/lang/String; = "ims_volte"

.field private static mRegiIndicatorID:Ljava/lang/String;

.field private static mShowVoWIFILabel:[Z

.field private static mVowifiOperatorLabel:[Ljava/lang/String;

.field private static mVowifiOperatorLabelOngoing:[I

.field private static mWifiSubTextOnLockScreen:[Ljava/lang/String;


# instance fields
.field private VOLTE_ICON_SLOT:Ljava/lang/String;

.field private mConnectivityManager:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/content/Context;

.field private mCurrentInRoaming:Z

.field protected mCurrentNetworkType:I

.field private mCurrentPhoneState:I

.field protected mCurrentServiceState:I

.field protected mCurrentVoiceRatType:I

.field private mDisplayDensity:I

.field private mForceRefreshIcon:Z

.field private final mIconBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mIsFirstVoLTEIconShown:Z

.field private mIsSilentRedialInProgress:Z

.field private mLastRcsResourceId:I

.field private mLastRcsVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

.field private mLastVoLTEResourceId:I

.field private mLastVoLTEVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

.field private mMno:Lcom/sec/internal/ims/util/Mno;

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mOmcCode:Ljava/lang/String;

.field private final mPackageName:Ljava/lang/String;

.field private final mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

.field private mPhoneId:I

.field private mPhoneStateListener:Landroid/telephony/PhoneStateListener;

.field private final mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

.field private final mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

.field private final mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private mUseDualVolteIcon:Z

.field private final mVolteNotiObserver:Landroid/database/ContentObserver;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 55
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    .line 62
    const-string/jumbo v0, "stat_notify_rcs_service_avaliable_1"

    const-string/jumbo v1, "stat_notify_rcs_service_avaliable_2"

    const-string/jumbo v2, "stat_notify_rcs_service_avaliable"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->RCS_ICON_NAME_DUAL:[Ljava/lang/String;

    .line 111
    const/4 v0, 0x3

    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mShowVoWIFILabel:[Z

    .line 112
    const-string v0, ""

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegiIndicatorID:Ljava/lang/String;

    .line 113
    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_1

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabelOngoing:[I

    .line 114
    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mWifiSubTextOnLockScreen:[Ljava/lang/String;

    .line 115
    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabel:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/imsservice/PdnController;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "regMgr"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p3, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    .line 103
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastVoLTEResourceId:I

    .line 104
    iput v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastRcsResourceId:I

    .line 105
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastVoLTEVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 106
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastRcsVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 107
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 122
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mUseDualVolteIcon:Z

    .line 123
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIsFirstVoLTEIconShown:Z

    .line 125
    iput v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mDisplayDensity:I

    .line 126
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mForceRefreshIcon:Z

    .line 957
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager$1;-><init>(Lcom/sec/internal/ims/imsservice/ImsIconManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 1019
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager$2;-><init>(Lcom/sec/internal/ims/imsservice/ImsIconManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIconBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 1057
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$3;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager$3;-><init>(Lcom/sec/internal/ims/imsservice/ImsIconManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVolteNotiObserver:Landroid/database/ContentObserver;

    .line 130
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ImsIconManager:"

    invoke-static {v0, p5, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 132
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPackageName:Ljava/lang/String;

    .line 135
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 137
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 138
    iput-object p3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 140
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mOmcCode:Ljava/lang/String;

    .line 141
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->showDualVolteIcon()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mUseDualVolteIcon:Z

    .line 143
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 146
    iput p5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 148
    const/16 v0, 0x21

    .line 150
    .local v0, "events":I
    new-instance v1, Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    .line 152
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isSKTOmcCode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 153
    const-string/jumbo v1, "volte_noti_settings"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 154
    .local v1, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVolteNotiObserver:Landroid/database/ContentObserver;

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 157
    .end local v1    # "uri":Landroid/net/Uri;
    :cond_0
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 158
    .local v1, "iconIntentFilter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.PHONE_NEED_SILENT_REDIAL"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 159
    const-string v2, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 160
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIconBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 162
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    const-string v3, "notification"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mNotificationManager:Landroid/app/NotificationManager;

    .line 165
    invoke-virtual {p0, p4, p5}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->initConfiguration(Lcom/sec/internal/ims/util/Mno;I)V

    .line 166
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 53
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/ImsIconManager;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    return v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/imsservice/ImsIconManager;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mDisplayDensity:I

    return v0
.end method

.method static synthetic access$1002(Lcom/sec/internal/ims/imsservice/ImsIconManager;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;
    .param p1, "x1"    # I

    .line 53
    iput p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mDisplayDensity:I

    return p1
.end method

.method static synthetic access$1102(Lcom/sec/internal/ims/imsservice/ImsIconManager;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;
    .param p1, "x1"    # Z

    .line 53
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mForceRefreshIcon:Z

    return p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/ImsIconManager;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentPhoneState:I

    return v0
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/imsservice/ImsIconManager;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;
    .param p1, "x1"    # I

    .line 53
    iput p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentPhoneState:I

    return p1
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/util/Mno;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/ImsIconManager;Lcom/sec/internal/ims/util/Mno;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/Mno;

    .line 53
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->needHideIconWhenCSCall(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/imsservice/ImsIconManager;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;
    .param p1, "x1"    # Z

    .line 53
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIsSilentRedialInProgress:Z

    return p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentInRoaming:Z

    return v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Landroid/net/ConnectivityManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mConnectivityManager:Landroid/net/ConnectivityManager;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Lcom/sec/internal/ims/imsservice/PdnController;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/imsservice/ImsIconManager;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsIconManager;

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private checkKORVolteIcon()Z
    .locals 11

    .line 777
    const/4 v0, 0x0

    .line 778
    .local v0, "showRegicon":Z
    const/4 v1, 0x0

    .line 779
    .local v1, "isVolteFeatureEnabled":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationList()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/ImsRegistration;

    .line 780
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    const-string v4, "mmtel"

    invoke-virtual {v3, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 781
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v4

    if-nez v4, :cond_0

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    const/16 v5, 0xd

    if-ne v4, v5, :cond_0

    .line 783
    const/4 v1, 0x1

    .line 785
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    goto :goto_0

    .line 786
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState()I

    move-result v2

    .line 787
    .local v2, "mSimState":I
    const/4 v3, 0x0

    if-eqz v2, :cond_f

    const/4 v4, 0x1

    if-ne v2, v4, :cond_2

    goto/16 :goto_5

    .line 793
    :cond_2
    iget v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    if-nez v5, :cond_3

    .line 794
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v6, "checkKORVolteIcon : network is unknown."

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 795
    return v3

    .line 797
    :cond_3
    const-string/jumbo v5, "ril.currentplmn"

    invoke-static {v5}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "oversea"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 798
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkKORVolteIcon : on roaming. Volte featuremask = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 800
    return v1

    .line 802
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKTTOmcCode()Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_9

    .line 803
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    const/4 v7, -0x1

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v5

    .line 806
    .local v5, "voicecallType":I
    if-ne v5, v7, :cond_6

    .line 807
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$UserHandle;->myUserId()I

    move-result v6

    if-eqz v6, :cond_5

    .line 808
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v8, "checkKORVolteIcon : Settings not found, return VOLTE_PREFERRED"

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 810
    const/4 v5, 0x0

    goto :goto_1

    .line 812
    :cond_5
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v8, "checkKORVolteIcon : Settings not found"

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 813
    const/4 v5, -0x1

    .line 816
    :cond_6
    :goto_1
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "checkKORVolteIcon : KT device and KT sim, ServiceState = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 817
    invoke-interface {v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDataServiceState()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", voicecall_type = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 816
    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 819
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getServiceState()I

    move-result v6

    if-nez v6, :cond_8

    if-eqz v5, :cond_7

    const/4 v6, 0x2

    if-ne v5, v6, :cond_8

    :cond_7
    move v3, v4

    :cond_8
    move v0, v3

    .line 821
    .end local v5    # "voicecallType":I
    goto/16 :goto_4

    :cond_9
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_a

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v5

    if-nez v5, :cond_a

    .line 822
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v5, "checkKORVolteIcon : SIM card is LGT and device is not KOR open, return false"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 824
    const/4 v0, 0x0

    goto/16 :goto_4

    .line 825
    :cond_a
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v5

    if-eqz v5, :cond_e

    .line 826
    const/4 v5, 0x0

    .line 827
    .local v5, "isHide":Z
    const/4 v6, 0x1

    .line 828
    .local v6, "volteNoti":I
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_c

    .line 829
    iget-boolean v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIsSilentRedialInProgress:Z

    if-eqz v7, :cond_b

    .line 830
    const/4 v5, 0x1

    .line 832
    :cond_b
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isSKTOmcCode()Z

    move-result v7

    if-eqz v7, :cond_c

    .line 833
    const/4 v6, 0x0

    .line 835
    :try_start_0
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string/jumbo v8, "volte_noti_settings"

    invoke-static {v7, v8}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v7
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v6, v7

    .line 840
    goto :goto_2

    .line 837
    :catch_0
    move-exception v7

    .line 838
    .local v7, "e":Landroid/provider/Settings$SettingNotFoundException;
    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v9, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v10, "checkKORVolteIcon : volte_noti_settings is not exists"

    invoke-static {v8, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 845
    .end local v7    # "e":Landroid/provider/Settings$SettingNotFoundException;
    :cond_c
    :goto_2
    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v8, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "checkKORVolteIcon : volte_noti_settings = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", isVolteFeatureEnabled = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, ", isHide = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, ", ServiceState = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 847
    invoke-interface {v10}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getServiceState()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 845
    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 848
    if-ne v6, v4, :cond_d

    if-eqz v1, :cond_d

    if-nez v5, :cond_d

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 849
    invoke-interface {v7}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getServiceState()I

    move-result v7

    if-nez v7, :cond_d

    move v3, v4

    goto :goto_3

    :cond_d
    nop

    :goto_3
    move v0, v3

    .line 851
    .end local v5    # "isHide":Z
    .end local v6    # "volteNoti":I
    :cond_e
    :goto_4
    return v0

    .line 789
    :cond_f
    :goto_5
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v6, "SIM state is unknown or absent"

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 790
    return v3
.end method

.method private checkSameVoWIFILabel()Z
    .locals 4

    .line 562
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    sget v1, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne v0, v1, :cond_0

    .line 563
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    .local v0, "otherSlotIndex":I
    goto :goto_0

    .line 565
    .end local v0    # "otherSlotIndex":I
    :cond_0
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    .line 568
    .restart local v0    # "otherSlotIndex":I
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabelOngoing:[I

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    aget v3, v1, v2

    aget v1, v1, v0

    if-ne v3, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mWifiSubTextOnLockScreen:[Ljava/lang/String;

    aget-object v2, v1, v2

    aget-object v1, v1, v0

    .line 569
    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabel:[Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    aget-object v2, v1, v2

    aget-object v1, v1, v0

    .line 570
    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 568
    :goto_1
    return v1
.end method

.method private clearIcon()V
    .locals 2

    .line 1066
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    const-string v1, "com.samsung.rcs"

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconVisibility(Ljava/lang/String;Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;)V

    .line 1067
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->needShowNoCTCVoLTEIcon()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1068
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconVisibility(Ljava/lang/String;Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;)V

    .line 1070
    :cond_0
    return-void
.end method

.method private fillWifiLabel()V
    .locals 8

    .line 532
    const-string/jumbo v0, "stat_notify_wfc_warning"

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegiIndicatorID:Ljava/lang/String;

    .line 534
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabelOngoing:[I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    .line 535
    const/4 v3, 0x0

    const-string/jumbo v4, "vowifi_operator_label_ongoing"

    invoke-static {v2, v1, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v2

    aput v2, v0, v1

    .line 537
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mWifiSubTextOnLockScreen:[Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    .line 538
    const-string/jumbo v5, "vowifi_subtext_on_lockscreen"

    const-string v6, ""

    invoke-static {v2, v1, v5, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 540
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabel:[Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    .line 541
    const-string/jumbo v7, "vowifi_operator_label"

    invoke-static {v2, v1, v7, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 544
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    sget v1, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne v0, v1, :cond_0

    .line 545
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    .local v0, "otherSlotIndex":I
    goto :goto_0

    .line 547
    .end local v0    # "otherSlotIndex":I
    :cond_0
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    .line 550
    .restart local v0    # "otherSlotIndex":I
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabelOngoing:[I

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    .line 551
    invoke-static {v2, v0, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v2

    aput v2, v1, v0

    .line 553
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mWifiSubTextOnLockScreen:[Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    .line 554
    invoke-static {v2, v0, v5, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 556
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabel:[Ljava/lang/String;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    .line 557
    invoke-static {v2, v0, v7, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 558
    return-void
.end method

.method private getDualIMSIconName(Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;)Ljava/lang/String;
    .locals 6
    .param p1, "select"    # Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    .line 888
    const-string/jumbo v0, "stat_notify_volte_service_avaliable"

    .line 890
    .local v0, "iconName":Ljava/lang/String;
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mUseDualVolteIcon:Z

    if-eqz v1, :cond_3

    .line 891
    const-string v1, ""

    .line 892
    .local v1, "projection":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsIconManager$4;->$SwitchMap$com$sec$internal$ims$imsservice$ImsIconManager$Icon:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1

    const/4 v4, 0x2

    if-eq v2, v4, :cond_0

    .line 900
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Wrong select"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 897
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "vowifi_regi_icon_id"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    add-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 898
    goto :goto_0

    .line 894
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "volte_regi_icon_id"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    add-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 895
    nop

    .line 904
    :goto_0
    const-string v2, ""

    .line 905
    .local v2, "volteIconId":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 906
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v5, ""

    invoke-static {v3, v4, v1, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 909
    :cond_2
    move-object v0, v2

    .line 911
    .end local v1    # "projection":Ljava/lang/String;
    .end local v2    # "volteIconId":Ljava/lang/String;
    :cond_3
    return-object v0
.end method

.method private getVolteIconName(Z)Ljava/lang/String;
    .locals 5
    .param p1, "isSuspend"    # Z

    .line 861
    const-string/jumbo v0, "stat_notify_volte_service_avaliable"

    .line 863
    .local v0, "iconName":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 866
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 867
    const-string/jumbo v0, "stat_sys_phone_call"

    goto :goto_0

    .line 868
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isSKTOmcCode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 869
    const-string/jumbo v0, "stat_sys_phone_call_skt"

    goto :goto_0

    .line 870
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKTTOmcCode()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 871
    const-string/jumbo v0, "stat_sys_phone_call_kt"

    goto :goto_0

    .line 873
    :cond_2
    const-string/jumbo v0, "stat_sys_phone_call_lgt"

    goto :goto_0

    .line 876
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 877
    const-string/jumbo v3, "volte_regi_icon_id"

    const-string v4, ""

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 879
    .local v1, "volteIconId":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 880
    move-object v0, v1

    .line 884
    .end local v1    # "volteIconId":Ljava/lang/String;
    :cond_4
    :goto_0
    return-object v0
.end method

.method private getVowifiIconName()Ljava/lang/String;
    .locals 4

    .line 855
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 856
    const-string/jumbo v2, "vowifi_regi_icon_id"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 857
    .local v0, "iconName":Ljava/lang/String;
    return-object v0
.end method

.method private hasVolteService(Lcom/sec/ims/ImsRegistration;)Z
    .locals 2
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 523
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    .line 524
    const-string v0, "mmtel"

    invoke-virtual {p1, v0}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 525
    const-string v0, "mmtel-video"

    invoke-virtual {p1, v0}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 524
    :goto_1
    return v0

    .line 527
    :cond_2
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v0

    return v0
.end method

.method private isOtherSimInCallStatus()Z
    .locals 5

    .line 1073
    const/4 v0, 0x0

    .line 1074
    .local v0, "isCallStatus":Z
    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const/4 v2, 0x1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1075
    .local v1, "otherPhoneId":I
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v3

    .line 1076
    .local v3, "otherStatus":I
    const/4 v4, 0x2

    if-eq v3, v4, :cond_1

    if-ne v3, v2, :cond_2

    .line 1077
    :cond_1
    const/4 v0, 0x1

    .line 1079
    :cond_2
    return v0
.end method

.method private isRcsRegistered(IZ)Z
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "isSuspend"    # Z

    .line 594
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 595
    .local v0, "regArray":[Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 596
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 597
    .local v4, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v5

    if-eqz v5, :cond_2

    if-nez p2, :cond_2

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_0

    iget v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentServiceState:I

    if-nez v5, :cond_2

    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_1

    .line 599
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isOtherSimInCallStatus()Z

    move-result v5

    if-nez v5, :cond_2

    .line 600
    :cond_1
    const/4 v1, 0x1

    return v1

    .line 596
    .end local v4    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 604
    :cond_3
    return v1
.end method

.method private isServiceAvailable(Ljava/lang/String;)Z
    .locals 9
    .param p1, "service"    # Ljava/lang/String;

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mOmcCode:Ljava/lang/String;

    const-string v1, "ATT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "mmtel-video"

    const/16 v2, 0x12

    const-string v3, "mmtel"

    const/16 v4, 0xd

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_3

    .line 187
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    iget v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 188
    const-string v8, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v0, v7, v8}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 187
    const-string v7, "Softphone"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    return v6

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-interface {v0, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    .line 193
    .local v0, "currentNetwork":I
    if-eq v0, v4, :cond_2

    if-eq v0, v2, :cond_2

    .line 195
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 196
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    nop

    .line 195
    :goto_0
    return v5

    .line 198
    :cond_2
    return v6

    .line 200
    .end local v0    # "currentNetwork":I
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->BOG:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->DIGI:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELECOM_ITALY:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VODAFONE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 207
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NEWZEALAND:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v7, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->WINDTRE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v7, :cond_4

    goto :goto_1

    .line 222
    :cond_4
    return v6

    .line 211
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-interface {v0, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    .line 212
    .restart local v0    # "currentNetwork":I
    if-eq v0, v4, :cond_7

    if-ne v0, v2, :cond_6

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 214
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    .line 218
    :cond_6
    return v5

    .line 215
    :cond_7
    :goto_2
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 216
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    move v5, v6

    .line 215
    :cond_9
    return v5
.end method

.method private isVoWIFIRegistered(I)Z
    .locals 7
    .param p1, "phoneId"    # I

    .line 574
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 575
    .local v0, "regArray":[Lcom/sec/ims/ImsRegistration;
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 576
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 577
    .local v4, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 578
    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v5

    if-nez v5, :cond_1

    .line 579
    const-string v5, "mmtel"

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isServiceAvailable(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 580
    const-string v5, "mmtel-video"

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isServiceAvailable(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 581
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v5, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v5

    .line 582
    .local v5, "currentNetwork":I
    const/16 v6, 0x12

    if-ne v5, v6, :cond_1

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 583
    invoke-virtual {v6, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 584
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v3, "isVoWIFIRegistered"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 585
    const/4 v1, 0x1

    return v1

    .line 576
    .end local v4    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v5    # "currentNetwork":I
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 590
    :cond_2
    return v1
.end method

.method private needHideIconWhenCSCall(Lcom/sec/internal/ims/util/Mno;)Z
    .locals 1
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 227
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isLatin()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->PTR:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NETHERLAND:Lcom/sec/internal/ims/util/Mno;

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->MTS_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private needShowNoCTCVoLTEIcon()Z
    .locals 6

    .line 233
    const/4 v0, 0x0

    .line 234
    .local v0, "result":Z
    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 235
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getRilSimOperator()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CTC"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mUseDualVolteIcon:Z

    if-nez v2, :cond_0

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 236
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    if-ne v2, v3, :cond_1

    .line 237
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    const/4 v3, -0x1

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v2

    .line 239
    .local v2, "voiceType":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "airplane_mode_on"

    invoke-static {v3, v5, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    .line 241
    .local v3, "airPlaneModeOn":I
    if-nez v2, :cond_1

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    const/16 v5, 0xd

    if-ne v4, v5, :cond_1

    if-nez v3, :cond_1

    .line 244
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 245
    invoke-interface {v4, v5}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getCurrentPhoneTypeForSlot(I)I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentVoiceRatType:I

    const/4 v5, 0x7

    if-eq v4, v5, :cond_1

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentInRoaming:Z

    if-nez v4, :cond_1

    .line 248
    const/4 v0, 0x1

    .line 252
    .end local v2    # "voiceType":I
    .end local v3    # "airPlaneModeOn":I
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "needShowNoCTCVoLTEIcon: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 253
    return v0
.end method

.method private declared-synchronized showWifiRegistrationSateQuickPanel(IZ)V
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "onoff"    # Z

    monitor-enter p0

    .line 614
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mShowVoWIFILabel:[Z

    add-int/lit8 v1, p1, 0x1

    aget-boolean v0, v0, v1

    if-ne v0, p2, :cond_0

    .line 615
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no need to update mShowVoWIFILabel["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]  aready ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 616
    monitor-exit p0

    return-void

    .line 620
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/ImsIconManager;
    :cond_0
    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    .line 621
    :try_start_1
    const-string v1, "imsicon_channel_both"

    .local v1, "channelName":Ljava/lang/String;
    goto :goto_0

    .line 622
    .end local v1    # "channelName":Ljava/lang/String;
    :cond_1
    if-nez p1, :cond_2

    .line 623
    const-string v1, "imsicon_channel_0"

    .restart local v1    # "channelName":Ljava/lang/String;
    goto :goto_0

    .line 625
    .end local v1    # "channelName":Ljava/lang/String;
    :cond_2
    const-string v1, "imsicon_channel_1"

    .line 628
    .restart local v1    # "channelName":Ljava/lang/String;
    :goto_0
    const/16 v2, -0x6687

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq p1, v0, :cond_3

    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mShowVoWIFILabel:[Z

    aget-boolean v0, v0, v3

    if-ne v0, v4, :cond_3

    .line 629
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mNotificationManager:Landroid/app/NotificationManager;

    const-string v5, "imsicon_channel_both"

    invoke-virtual {v0, v5, v2}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V

    .line 632
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "show notification VoWiFi tag["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] in quick panel ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 633
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mShowVoWIFILabel:[Z

    add-int/lit8 v5, p1, 0x1

    aput-boolean p2, v0, v5

    .line 636
    if-gtz p1, :cond_4

    .line 637
    const/4 v0, 0x0

    .local v0, "slotIndex":I
    goto :goto_1

    .line 639
    .end local v0    # "slotIndex":I
    :cond_4
    move v0, v4

    .line 642
    .restart local v0    # "slotIndex":I
    :goto_1
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1a

    if-lt v5, v6, :cond_5

    .line 647
    new-instance v5, Landroid/app/NotificationChannel;

    const-string v7, "imsicon_channel"

    const/4 v8, 0x2

    invoke-direct {v5, v7, v1, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 649
    .local v5, "channel":Landroid/app/NotificationChannel;
    invoke-virtual {v5, v3}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 650
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v7, v5}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 653
    .end local v5    # "channel":Landroid/app/NotificationChannel;
    :cond_5
    if-eqz p2, :cond_9

    .line 654
    new-instance v5, Landroid/app/Notification$Builder;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 655
    .local v5, "mBuilder":Landroid/app/Notification$Builder;
    const-string v7, "drawable"

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegiIndicatorID:Ljava/lang/String;

    invoke-virtual {p0, v7, v8}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->getResourceIdByName(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 656
    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabel:[Ljava/lang/String;

    aget-object v7, v7, v0

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 657
    const-wide/16 v7, 0x0

    invoke-virtual {v5, v7, v8}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 658
    invoke-virtual {v5, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 660
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mWifiSubTextOnLockScreen:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 661
    const-string/jumbo v3, "string"

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mWifiSubTextOnLockScreen:[Ljava/lang/String;

    aget-object v7, v7, v0

    .line 662
    invoke-virtual {p0, v3, v7}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->getResourceIdByName(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 663
    .local v3, "string_identifier":I
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 664
    .local v7, "wifi_label_msg":Ljava/lang/String;
    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 665
    new-instance v8, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v8}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {v8, v7}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 668
    .end local v3    # "string_identifier":I
    .end local v7    # "wifi_label_msg":Ljava/lang/String;
    :cond_6
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mVowifiOperatorLabelOngoing:[I

    aget v3, v3, v0

    if-ne v3, v4, :cond_7

    .line 669
    invoke-virtual {v5, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 672
    :cond_7
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_8

    .line 677
    const-string v3, "imsicon_channel"

    invoke-virtual {v5, v3}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 679
    :cond_8
    invoke-virtual {v5}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v3

    .line 680
    .local v3, "wifi_notify":Landroid/app/Notification;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v4, v1, v2, v3}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    .line 681
    .end local v3    # "wifi_notify":Landroid/app/Notification;
    .end local v5    # "mBuilder":Landroid/app/Notification$Builder;
    goto :goto_2

    .line 682
    :cond_9
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v3, v1, v2}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 684
    :goto_2
    monitor-exit p0

    return-void

    .line 613
    .end local v0    # "slotIndex":I
    .end local v1    # "channelName":Ljava/lang/String;
    .end local p1    # "phoneId":I
    .end local p2    # "onoff":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method protected getResourceIdByName(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .line 772
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, p2, p1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public initConfiguration(Lcom/sec/internal/ims/util/Mno;I)V
    .locals 3
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p2, "phoneId"    # I

    .line 169
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v2, "initConfiguration:"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 171
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 172
    iput p2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ims_volte"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    const-string v1, "2"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    .line 174
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIsSilentRedialInProgress:Z

    .line 176
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->hasListener(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 177
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->unRegisterPhoneStateListener()V

    .line 180
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->registerPhoneStateListener()V

    .line 181
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->clearIcon()V

    .line 182
    return-void
.end method

.method public registerPhoneStateListener()V
    .locals 4

    .line 915
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string/jumbo v2, "registerPhoneStateListener:"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 917
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v0

    .line 918
    .local v0, "subId":I
    if-gez v0, :cond_0

    .line 919
    return-void

    .line 922
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DSDS_SI_DDS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 923
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 924
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "do not register to non-DDS PhoneStateListener"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    return-void

    .line 928
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-virtual {v1, v2, v0, v3}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->registerListener(Landroid/telephony/PhoneStateListener;II)V

    .line 929
    return-void
.end method

.method public setCurrentNetworkType(I)V
    .locals 4
    .param p1, "networkType"    # I

    .line 938
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setCurrentNetworkType:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 939
    iput p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    .line 940
    return-void
.end method

.method public setCurrentRoamingState(Z)V
    .locals 4
    .param p1, "InRoaming"    # Z

    .line 953
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setCurrentRoamingState:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 954
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentInRoaming:Z

    .line 955
    return-void
.end method

.method public setCurrentServiceState(I)V
    .locals 4
    .param p1, "serviceState"    # I

    .line 943
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setCurrentServiceState:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 944
    iput p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentServiceState:I

    .line 945
    return-void
.end method

.method public setCurrentVoiceRatType(I)V
    .locals 4
    .param p1, "VoiceRatType"    # I

    .line 948
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setCurrentVoiceRatType:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 949
    iput p1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentVoiceRatType:I

    .line 950
    return-void
.end method

.method protected setIconSlot(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "slotName"    # Ljava/lang/String;
    .param p2, "resourceName"    # Ljava/lang/String;
    .param p3, "description"    # Ljava/lang/String;

    .line 696
    const-string v0, "drawable"

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->getResourceIdByName(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 697
    .local v0, "resourceId":I
    const/4 v1, 0x0

    .line 699
    .local v1, "isNeedToUpdate":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 700
    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastVoLTEResourceId:I

    if-eq v2, v0, :cond_2

    .line 701
    iput v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastVoLTEResourceId:I

    .line 702
    const/4 v1, 0x1

    goto :goto_0

    .line 704
    :cond_0
    const-string v2, "com.samsung.rcs"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 705
    const-string p3, "RCS"

    .line 706
    const/4 v1, 0x1

    goto :goto_0

    .line 708
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Wrong slot name: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 711
    :cond_2
    :goto_0
    if-nez v1, :cond_3

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mForceRefreshIcon:Z

    if-eqz v2, :cond_4

    .line 713
    :cond_3
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "statusbar"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/StatusBarManager;

    .line 715
    .local v2, "sm":Landroid/app/StatusBarManager;
    const/4 v3, 0x0

    invoke-virtual {v2, p1, v0, v3, p3}, Landroid/app/StatusBarManager;->setIcon(Ljava/lang/String;IILjava/lang/String;)V

    .line 717
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "setIconSlot: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " (id: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 721
    .end local v2    # "sm":Landroid/app/StatusBarManager;
    goto :goto_1

    .line 719
    :catch_0
    move-exception v2

    .line 720
    .local v2, "e":Ljava/lang/SecurityException;
    invoke-virtual {v2}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 723
    .end local v2    # "e":Ljava/lang/SecurityException;
    :cond_4
    :goto_1
    return-void
.end method

.method protected setIconVisibility(Ljava/lang/String;Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;)V
    .locals 9
    .param p1, "slotName"    # Ljava/lang/String;
    .param p2, "visible"    # Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 734
    const/4 v0, 0x0

    .line 735
    .local v0, "isNeedToUpdate":Z
    const-string v1, "!@Boot: "

    .line 736
    .local v1, "prefixBootLog":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 737
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastVoLTEVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    if-eq v2, p2, :cond_2

    .line 738
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastVoLTEVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 739
    const/4 v0, 0x1

    goto :goto_0

    .line 741
    :cond_0
    const-string v2, "com.samsung.rcs"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 742
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastRcsVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    if-eq v2, p2, :cond_2

    .line 743
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastRcsVisiblity:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 744
    const/4 v0, 0x1

    goto :goto_0

    .line 747
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Wrong slot name: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 750
    :cond_2
    :goto_0
    if-nez v0, :cond_3

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mForceRefreshIcon:Z

    if-eqz v2, :cond_6

    .line 752
    :cond_3
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "statusbar"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/StatusBarManager;

    .line 754
    .local v2, "sm":Landroid/app/StatusBarManager;
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    const/4 v4, 0x1

    if-ne p2, v3, :cond_4

    move v3, v4

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, p1, v3}, Landroid/app/StatusBarManager;->setIconVisibility(Ljava/lang/String;Z)V

    .line 756
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "]"

    const-string v6, ": ["

    const-string/jumbo v7, "setIconVisibility: "

    if-eqz v3, :cond_5

    .line 757
    :try_start_1
    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIsFirstVoLTEIconShown:Z

    if-nez v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    if-ne p2, v3, :cond_5

    .line 758
    iput-boolean v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIsFirstVoLTEIconShown:Z

    .line 759
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v4, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 763
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0

    .line 767
    .end local v2    # "sm":Landroid/app/StatusBarManager;
    goto :goto_2

    .line 765
    :catch_0
    move-exception v2

    .line 766
    .local v2, "e":Ljava/lang/SecurityException;
    invoke-virtual {v2}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 769
    .end local v2    # "e":Ljava/lang/SecurityException;
    :cond_6
    :goto_2
    return-void
.end method

.method public unRegisterPhoneStateListener()V
    .locals 3

    .line 932
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string/jumbo v2, "unRegisterPhoneStateListener:"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 934
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->unRegisterListener(I)V

    .line 935
    return-void
.end method

.method public updateIconWithDDSChange()V
    .locals 4

    .line 1083
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DSDS_SI_DDS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1084
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mLastVoLTEResourceId:I

    .line 1086
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1087
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getRilSimOperator()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CTC"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 1088
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 1089
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string/jumbo v3, "updateIconWithDDSChange"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1090
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->updateRegistrationIcon(Z)V

    .line 1093
    .end local v0    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    return-void
.end method

.method public updateRegistrationIcon(Z)V
    .locals 27
    .param p1, "isSuspend"    # Z

    .line 257
    move-object/from16 v1, p0

    move/from16 v2, p1

    const/4 v0, 0x1

    .line 258
    .local v0, "showRcsIcon":Z
    const/4 v3, 0x1

    .line 260
    .local v3, "showVolteIcon":Z
    const/4 v4, 0x0

    .line 261
    .local v4, "showVoWiFiIcon":Z
    const/4 v5, 0x0

    .line 262
    .local v5, "showVolteRegIcon":Z
    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 263
    .local v7, "removeIconNoSvc":Ljava/lang/Integer;
    const-string v8, ""

    .line 266
    .local v8, "voWiFiOperatorLabel":Ljava/lang/String;
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 267
    const-string/jumbo v11, "show_vowifi_regi_icon"

    invoke-static {v9, v10, v11, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v4

    .line 269
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 270
    const-string/jumbo v11, "show_volte_regi_icon"

    invoke-static {v9, v10, v11, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v5

    .line 271
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 272
    const-string/jumbo v11, "remove_icon_nosvc"

    invoke-static {v9, v10, v11, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v9

    .line 271
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 273
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 274
    const-string/jumbo v11, "vowifi_operator_label"

    const-string v12, ""

    invoke-static {v9, v10, v11, v12}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 276
    const/4 v9, 0x0

    .line 277
    .local v9, "volteReg":Z
    const/4 v10, 0x0

    .line 278
    .local v10, "rcsReg":Z
    const/4 v11, 0x0

    .line 279
    .local v11, "vowifiReg":Z
    const/4 v12, 0x0

    .line 281
    .local v12, "mdecReg":Z
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isDebuggable()Z

    move-result v13

    if-nez v13, :cond_2

    .line 282
    if-nez v5, :cond_0

    .line 283
    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v15, "Volte/RCS RegistrationIcon: turned off."

    invoke-static {v13, v14, v15}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 284
    const/4 v3, 0x0

    .line 287
    :cond_0
    iget-object v13, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v14, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v13, v14, :cond_1

    .line 288
    const/4 v0, 0x0

    move v13, v0

    goto :goto_0

    .line 287
    :cond_1
    move v13, v0

    goto :goto_0

    .line 281
    :cond_2
    move v13, v0

    .line 292
    .end local v0    # "showRcsIcon":Z
    .local v13, "showRcsIcon":Z
    :goto_0
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->needHideIconWhenCSCall(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 293
    if-eqz v4, :cond_3

    iget-boolean v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mIsSilentRedialInProgress:Z

    if-eqz v0, :cond_3

    .line 294
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v15, "VoWIFI Special Req.: Hide vowifi icon when CSFB"

    invoke-static {v0, v14, v15}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 295
    const/4 v4, 0x0

    .line 299
    :cond_3
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mOmcCode:Ljava/lang/String;

    const-string v14, "DCM"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 300
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-virtual {v0, v14}, Lcom/sec/internal/ims/imsservice/PdnController;->getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v0

    sget-object v14, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v14, :cond_4

    .line 301
    const/4 v3, 0x0

    .line 305
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    const/16 v14, 0x12

    const/4 v15, 0x1

    if-eqz v0, :cond_5

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 307
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->checkKORVolteIcon()Z

    move-result v3

    .line 308
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v6, :cond_7

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 309
    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getServiceState()I

    move-result v0

    if-nez v0, :cond_7

    .line 311
    const/4 v9, 0x1

    goto :goto_1

    .line 313
    :cond_5
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v15, :cond_7

    .line 314
    iget v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentServiceState:I

    if-nez v0, :cond_6

    iget v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentNetworkType:I

    const/16 v6, 0xd

    if-eq v0, v6, :cond_7

    if-eq v0, v14, :cond_7

    .line 317
    :cond_6
    const/4 v3, 0x0

    .line 321
    :cond_7
    :goto_1
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v6, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-interface {v0, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v6

    .line 322
    .local v6, "regArray":[Lcom/sec/ims/ImsRegistration;
    if-eqz v6, :cond_1d

    .line 323
    array-length v15, v6

    move/from16 v17, v3

    const/4 v3, 0x0

    .end local v3    # "showVolteIcon":Z
    .local v17, "showVolteIcon":Z
    :goto_2
    if-ge v3, v15, :cond_1c

    aget-object v14, v6, v3

    .line 324
    .local v14, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-direct {v1, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->hasVolteService(Lcom/sec/ims/ImsRegistration;)Z

    move-result v19

    .line 325
    .local v19, "hasVolteService":Z
    if-eqz v19, :cond_12

    .line 326
    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-nez v0, :cond_11

    .line 327
    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v0

    if-nez v0, :cond_10

    .line 328
    const-string v0, "mmtel"

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isServiceAvailable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 329
    const-string v0, "mmtel-video"

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isServiceAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_3

    :cond_8
    move/from16 v21, v5

    move-object/from16 v22, v7

    move/from16 v24, v10

    move/from16 v25, v11

    move/from16 v26, v12

    const/16 v10, 0x12

    goto/16 :goto_6

    .line 330
    :cond_9
    :goto_3
    const/4 v0, 0x1

    .line 332
    .end local v9    # "volteReg":Z
    .local v0, "volteReg":Z
    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v9

    .line 333
    .local v9, "handle":I
    move/from16 v20, v0

    .end local v0    # "volteReg":Z
    .local v20, "volteReg":Z
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetwork(I)I

    move-result v0

    .line 334
    .local v0, "currentNetwork":I
    move/from16 v21, v5

    .end local v5    # "showVolteRegIcon":Z
    .local v21, "showVolteRegIcon":Z
    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getRegiRat()I

    move-result v5

    .line 335
    .local v5, "currentRegiRat":I
    move-object/from16 v22, v7

    .end local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .local v22, "removeIconNoSvc":Ljava/lang/Integer;
    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    move/from16 v23, v9

    .end local v9    # "handle":I
    .local v23, "handle":I
    iget v9, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    move/from16 v24, v10

    .end local v10    # "rcsReg":Z
    .local v24, "rcsReg":Z
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v25, v11

    .end local v11    # "vowifiReg":Z
    .local v25, "vowifiReg":Z
    const-string v11, "getRegiRat ["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "]"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 336
    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v9, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v26, v12

    .end local v12    # "mdecReg":Z
    .local v26, "mdecReg":Z
    const-string v12, "getCurrentNetwork ["

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 337
    const/16 v7, 0x12

    if-ne v0, v7, :cond_f

    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v9, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 338
    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v7

    if-nez v7, :cond_c

    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->CELLC_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v9, :cond_b

    .line 340
    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getNetworkType()I

    move-result v7

    const/4 v9, 0x1

    if-ne v9, v7, :cond_a

    goto :goto_4

    :cond_a
    const/16 v10, 0x12

    goto :goto_5

    .line 338
    :cond_b
    const/16 v10, 0x12

    goto :goto_5

    .line 341
    :cond_c
    :goto_4
    const/4 v7, 0x0

    .line 342
    .end local v20    # "volteReg":Z
    .local v7, "volteReg":Z
    const/4 v9, 0x1

    .line 343
    .end local v25    # "vowifiReg":Z
    .local v9, "vowifiReg":Z
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->CHT:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v11, :cond_d

    const/16 v10, 0x12

    if-eq v5, v10, :cond_e

    .line 345
    const/4 v7, 0x1

    .line 346
    const/4 v9, 0x0

    move v11, v9

    move v9, v7

    goto :goto_7

    .line 343
    :cond_d
    const/16 v10, 0x12

    .line 351
    .end local v0    # "currentNetwork":I
    .end local v5    # "currentRegiRat":I
    .end local v23    # "handle":I
    :cond_e
    move v11, v9

    move v9, v7

    goto :goto_7

    .line 337
    .end local v7    # "volteReg":Z
    .end local v9    # "vowifiReg":Z
    .restart local v0    # "currentNetwork":I
    .restart local v5    # "currentRegiRat":I
    .restart local v20    # "volteReg":Z
    .restart local v23    # "handle":I
    .restart local v25    # "vowifiReg":Z
    :cond_f
    move v10, v7

    .line 351
    .end local v0    # "currentNetwork":I
    .end local v5    # "currentRegiRat":I
    .end local v23    # "handle":I
    :goto_5
    move/from16 v9, v20

    move/from16 v11, v25

    goto :goto_7

    .line 327
    .end local v20    # "volteReg":Z
    .end local v21    # "showVolteRegIcon":Z
    .end local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v24    # "rcsReg":Z
    .end local v25    # "vowifiReg":Z
    .end local v26    # "mdecReg":Z
    .local v5, "showVolteRegIcon":Z
    .local v7, "removeIconNoSvc":Ljava/lang/Integer;
    .local v9, "volteReg":Z
    .restart local v10    # "rcsReg":Z
    .restart local v11    # "vowifiReg":Z
    .restart local v12    # "mdecReg":Z
    :cond_10
    move/from16 v21, v5

    move-object/from16 v22, v7

    move/from16 v24, v10

    move/from16 v25, v11

    move/from16 v26, v12

    const/16 v10, 0x12

    .end local v5    # "showVolteRegIcon":Z
    .end local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v10    # "rcsReg":Z
    .end local v11    # "vowifiReg":Z
    .end local v12    # "mdecReg":Z
    .restart local v21    # "showVolteRegIcon":Z
    .restart local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v24    # "rcsReg":Z
    .restart local v25    # "vowifiReg":Z
    .restart local v26    # "mdecReg":Z
    goto :goto_6

    .line 326
    .end local v21    # "showVolteRegIcon":Z
    .end local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v24    # "rcsReg":Z
    .end local v25    # "vowifiReg":Z
    .end local v26    # "mdecReg":Z
    .restart local v5    # "showVolteRegIcon":Z
    .restart local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v10    # "rcsReg":Z
    .restart local v11    # "vowifiReg":Z
    .restart local v12    # "mdecReg":Z
    :cond_11
    move/from16 v21, v5

    move-object/from16 v22, v7

    move/from16 v24, v10

    move/from16 v25, v11

    move/from16 v26, v12

    const/16 v10, 0x12

    .end local v5    # "showVolteRegIcon":Z
    .end local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v10    # "rcsReg":Z
    .end local v11    # "vowifiReg":Z
    .end local v12    # "mdecReg":Z
    .restart local v21    # "showVolteRegIcon":Z
    .restart local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v24    # "rcsReg":Z
    .restart local v25    # "vowifiReg":Z
    .restart local v26    # "mdecReg":Z
    goto :goto_6

    .line 325
    .end local v21    # "showVolteRegIcon":Z
    .end local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v24    # "rcsReg":Z
    .end local v25    # "vowifiReg":Z
    .end local v26    # "mdecReg":Z
    .restart local v5    # "showVolteRegIcon":Z
    .restart local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v10    # "rcsReg":Z
    .restart local v11    # "vowifiReg":Z
    .restart local v12    # "mdecReg":Z
    :cond_12
    move/from16 v21, v5

    move-object/from16 v22, v7

    move/from16 v24, v10

    move/from16 v25, v11

    move/from16 v26, v12

    const/16 v10, 0x12

    .line 351
    .end local v5    # "showVolteRegIcon":Z
    .end local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v10    # "rcsReg":Z
    .end local v11    # "vowifiReg":Z
    .end local v12    # "mdecReg":Z
    .restart local v21    # "showVolteRegIcon":Z
    .restart local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v24    # "rcsReg":Z
    .restart local v25    # "vowifiReg":Z
    .restart local v26    # "mdecReg":Z
    :goto_6
    move/from16 v11, v25

    .end local v25    # "vowifiReg":Z
    .restart local v11    # "vowifiReg":Z
    :goto_7
    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v0

    const/4 v5, 0x2

    if-ne v0, v5, :cond_13

    .line 352
    const/4 v0, 0x1

    move v12, v0

    .end local v26    # "mdecReg":Z
    .local v0, "mdecReg":Z
    goto :goto_8

    .line 351
    .end local v0    # "mdecReg":Z
    .restart local v26    # "mdecReg":Z
    :cond_13
    move/from16 v12, v26

    .line 355
    .end local v26    # "mdecReg":Z
    .restart local v12    # "mdecReg":Z
    :goto_8
    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v0

    if-eqz v0, :cond_16

    if-nez v2, :cond_16

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_14

    iget v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentServiceState:I

    if-nez v0, :cond_16

    :cond_14
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_15

    .line 357
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isOtherSimInCallStatus()Z

    move-result v0

    if-nez v0, :cond_16

    .line 358
    :cond_15
    const/4 v0, 0x1

    move/from16 v24, v0

    .line 361
    :cond_16
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v5, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const/4 v7, 0x0

    invoke-static {v0, v7, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v5

    .line 364
    .local v5, "voiceType":I
    const/4 v7, 0x0

    .line 366
    .local v7, "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :try_start_0
    const-string v0, "com.sec.internal.ims.volte2.VolteServiceModule"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 367
    .local v0, "volteServiceClass":Ljava/lang/Class;
    const-string v10, "getEmergencySession"
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3

    move-object/from16 v20, v7

    move/from16 v23, v12

    const/4 v7, 0x0

    .end local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v12    # "mdecReg":Z
    .local v20, "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .local v23, "mdecReg":Z
    :try_start_1
    new-array v12, v7, [Ljava/lang/Class;

    invoke-virtual {v0, v10, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 368
    .local v7, "method":Ljava/lang/reflect/Method;
    if-eqz v7, :cond_17

    .line 369
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v10

    const-string v12, "VolteServiceModule"

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v10

    move-object/from16 v25, v0

    const/4 v12, 0x0

    .end local v0    # "volteServiceClass":Ljava/lang/Class;
    .local v25, "volteServiceClass":Ljava/lang/Class;
    new-array v0, v12, [Ljava/lang/Object;

    invoke-virtual {v7, v10, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v7, v0

    .end local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .local v0, "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    goto :goto_9

    .line 368
    .end local v25    # "volteServiceClass":Ljava/lang/Class;
    .local v0, "volteServiceClass":Ljava/lang/Class;
    .restart local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_17
    move-object/from16 v25, v0

    .end local v0    # "volteServiceClass":Ljava/lang/Class;
    .restart local v25    # "volteServiceClass":Ljava/lang/Class;
    move-object/from16 v7, v20

    .line 377
    .end local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v25    # "volteServiceClass":Ljava/lang/Class;
    .local v7, "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :goto_9
    move-object/from16 v20, v7

    goto :goto_e

    .line 375
    .end local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :catch_0
    move-exception v0

    goto :goto_a

    .line 373
    :catch_1
    move-exception v0

    goto :goto_b

    .line 371
    :catch_2
    move-exception v0

    goto :goto_c

    .line 375
    .end local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v23    # "mdecReg":Z
    .restart local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v12    # "mdecReg":Z
    :catch_3
    move-exception v0

    move-object/from16 v20, v7

    move/from16 v23, v12

    .line 376
    .end local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v12    # "mdecReg":Z
    .local v0, "e":Ljava/lang/NullPointerException;
    .restart local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v23    # "mdecReg":Z
    :goto_a
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_e

    .line 373
    .end local v0    # "e":Ljava/lang/NullPointerException;
    .end local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v23    # "mdecReg":Z
    .restart local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v12    # "mdecReg":Z
    :catch_4
    move-exception v0

    move-object/from16 v20, v7

    move/from16 v23, v12

    .line 374
    .end local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v12    # "mdecReg":Z
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    .restart local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v23    # "mdecReg":Z
    :goto_b
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    goto :goto_d

    .line 371
    .end local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v23    # "mdecReg":Z
    .restart local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v12    # "mdecReg":Z
    :catch_5
    move-exception v0

    move-object/from16 v20, v7

    move/from16 v23, v12

    .line 372
    .end local v7    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v12    # "mdecReg":Z
    .restart local v0    # "e":Ljava/lang/ReflectiveOperationException;
    .restart local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v23    # "mdecReg":Z
    :goto_c
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 377
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :goto_d
    nop

    .line 379
    :goto_e
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_18

    if-eqz v5, :cond_18

    .line 380
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v10, "KOR requirement"

    invoke-static {v0, v7, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 381
    const/4 v0, 0x0

    move/from16 v17, v0

    .line 384
    :cond_18
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->APT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v7, :cond_19

    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_19

    if-nez v5, :cond_19

    .line 385
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 386
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v0

    if-nez v0, :cond_19

    iget v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mCurrentPhoneState:I

    if-eqz v0, :cond_19

    .line 388
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v3, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const-string v7, "APT requirement, display VoLTE icon."

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 389
    const/4 v9, 0x1

    .line 390
    const/4 v11, 0x0

    .line 391
    move/from16 v3, v17

    move/from16 v10, v24

    goto :goto_f

    .line 394
    :cond_19
    if-nez v9, :cond_1a

    if-eqz v11, :cond_1b

    :cond_1a
    if-eqz v24, :cond_1b

    .line 395
    move/from16 v3, v17

    move/from16 v10, v24

    goto :goto_f

    .line 323
    .end local v5    # "voiceType":I
    .end local v14    # "reg":Lcom/sec/ims/ImsRegistration;
    .end local v19    # "hasVolteService":Z
    .end local v20    # "sessions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    move/from16 v5, v21

    move-object/from16 v7, v22

    move/from16 v12, v23

    move/from16 v10, v24

    const/16 v14, 0x12

    goto/16 :goto_2

    .end local v21    # "showVolteRegIcon":Z
    .end local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v23    # "mdecReg":Z
    .end local v24    # "rcsReg":Z
    .local v5, "showVolteRegIcon":Z
    .local v7, "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v10    # "rcsReg":Z
    .restart local v12    # "mdecReg":Z
    :cond_1c
    move/from16 v21, v5

    move-object/from16 v22, v7

    move/from16 v24, v10

    move/from16 v25, v11

    move/from16 v26, v12

    .end local v5    # "showVolteRegIcon":Z
    .end local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v10    # "rcsReg":Z
    .end local v11    # "vowifiReg":Z
    .end local v12    # "mdecReg":Z
    .restart local v21    # "showVolteRegIcon":Z
    .restart local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v24    # "rcsReg":Z
    .local v25, "vowifiReg":Z
    .restart local v26    # "mdecReg":Z
    move/from16 v3, v17

    move/from16 v23, v26

    goto :goto_f

    .line 322
    .end local v17    # "showVolteIcon":Z
    .end local v21    # "showVolteRegIcon":Z
    .end local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    .end local v24    # "rcsReg":Z
    .end local v25    # "vowifiReg":Z
    .end local v26    # "mdecReg":Z
    .restart local v3    # "showVolteIcon":Z
    .restart local v5    # "showVolteRegIcon":Z
    .restart local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v10    # "rcsReg":Z
    .restart local v11    # "vowifiReg":Z
    .restart local v12    # "mdecReg":Z
    :cond_1d
    move/from16 v21, v5

    move-object/from16 v22, v7

    .end local v5    # "showVolteRegIcon":Z
    .end local v7    # "removeIconNoSvc":Ljava/lang/Integer;
    .restart local v21    # "showVolteRegIcon":Z
    .restart local v22    # "removeIconNoSvc":Ljava/lang/Integer;
    move/from16 v23, v12

    .line 400
    .end local v12    # "mdecReg":Z
    .restart local v23    # "mdecReg":Z
    :goto_f
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v5, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "updateRegistrationIcon: VoLTE [show: "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, ", regi: "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, "] VoWiFi [show: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, "] RCS [show: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, "] (SUSPENDED: "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, ")"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 406
    const/4 v0, 0x0

    .line 407
    .local v0, "iconNametoSet":Ljava/lang/String;
    const/4 v5, 0x0

    .line 408
    .local v5, "description":Ljava/lang/String;
    iget-boolean v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mUseDualVolteIcon:Z

    const v12, 0x7f060001

    const/high16 v14, 0x7f060000

    if-eqz v7, :cond_20

    .line 409
    if-eqz v11, :cond_1e

    if-eqz v4, :cond_1e

    .line 410
    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->VOWIFI:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    invoke-direct {v1, v7}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->getDualIMSIconName(Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;)Ljava/lang/String;

    move-result-object v0

    .line 411
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_10

    .line 412
    :cond_1e
    if-eqz v9, :cond_1f

    if-eqz v3, :cond_1f

    .line 413
    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;->VOLTE:Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;

    invoke-direct {v1, v7}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->getDualIMSIconName(Lcom/sec/internal/ims/imsservice/ImsIconManager$Icon;)Ljava/lang/String;

    move-result-object v0

    .line 414
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_10

    .line 415
    :cond_1f
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->needShowNoCTCVoLTEIcon()Z

    move-result v7

    if-eqz v7, :cond_23

    .line 416
    const/4 v9, 0x1

    .line 417
    const/4 v3, 0x1

    .line 418
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "stat_sys_phone_no_volte_chn_hd"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    const/4 v14, 0x1

    add-int/2addr v12, v14

    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    .line 420
    :cond_20
    if-eqz v9, :cond_21

    if-eqz v3, :cond_21

    .line 421
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->getVolteIconName(Z)Ljava/lang/String;

    move-result-object v0

    .line 422
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_10

    .line 423
    :cond_21
    if-eqz v11, :cond_22

    if-eqz v4, :cond_22

    .line 424
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->getVowifiIconName()Ljava/lang/String;

    move-result-object v0

    .line 425
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v12}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_10

    .line 427
    :cond_22
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->needShowNoCTCVoLTEIcon()Z

    move-result v7

    if-eqz v7, :cond_23

    .line 428
    const/4 v9, 0x1

    .line 429
    const/4 v3, 0x1

    .line 430
    const-string/jumbo v0, "stat_sys_phone_no_volte_chn_ctc"

    .line 433
    :cond_23
    :goto_10
    if-nez v5, :cond_24

    .line 435
    const-string v5, ""

    .line 438
    :cond_24
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isDebuggable()Z

    move-result v7

    if-eqz v7, :cond_25

    if-eqz v23, :cond_25

    if-eqz v6, :cond_25

    array-length v7, v6

    const/4 v12, 0x1

    if-ne v7, v12, :cond_25

    .line 439
    const-string/jumbo v0, "stat_sys_phone_call_skt"

    .line 440
    const/4 v9, 0x1

    move-object v7, v0

    goto :goto_11

    .line 443
    :cond_25
    move-object v7, v0

    .end local v0    # "iconNametoSet":Ljava/lang/String;
    .local v7, "iconNametoSet":Ljava/lang/String;
    :goto_11
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 444
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    invoke-virtual {v1, v0, v7, v5}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconSlot(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    :cond_26
    if-eqz v3, :cond_28

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_29

    :cond_27
    if-nez v9, :cond_29

    :cond_28
    if-eqz v4, :cond_2a

    if-eqz v11, :cond_2a

    .line 451
    :cond_29
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    goto :goto_12

    :cond_2a
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 452
    .local v0, "visibility":Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
    :goto_12
    iget-object v12, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->VOLTE_ICON_SLOT:Ljava/lang/String;

    invoke-virtual {v1, v12, v0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconVisibility(Ljava/lang/String;Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;)V

    .line 454
    iget-object v12, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mContext:Landroid/content/Context;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    .line 455
    const-string/jumbo v15, "show_rcs_regi_icon"

    move/from16 v17, v3

    const/4 v3, 0x1

    .end local v3    # "showVolteIcon":Z
    .restart local v17    # "showVolteIcon":Z
    invoke-static {v12, v14, v15, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v12

    .line 457
    .local v12, "isRcsIconVisible":Z
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager;->LOG_TAG:Ljava/lang/String;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v0

    .end local v0    # "visibility":Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
    .local v18, "visibility":Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
    const-string v0, "isRcsIconVisible: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v14, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 458
    if-nez v12, :cond_2b

    const/4 v13, 0x0

    .line 462
    :cond_2b
    if-eqz v13, :cond_2c

    if-eqz v10, :cond_2c

    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    goto :goto_13

    :cond_2c
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->HIDE:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    :goto_13
    move-object v3, v0

    .line 463
    .end local v18    # "visibility":Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
    .local v3, "visibility":Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    const-string v15, "com.samsung.rcs"

    if-ne v3, v0, :cond_31

    .line 465
    :try_start_2
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v14, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v14, :cond_2d

    .line 466
    const-string/jumbo v0, "stat_notify_rcs"

    const/4 v14, 0x0

    invoke-virtual {v1, v15, v0, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconSlot(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 467
    :cond_2d
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 468
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 469
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->RCS_ICON_NAME_DUAL:[Ljava/lang/String;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    aget-object v0, v0, v14

    const/4 v14, 0x0

    invoke-virtual {v1, v15, v0, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconSlot(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    iget v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    if-nez v0, :cond_2e

    const/4 v0, 0x1

    goto :goto_14

    :cond_2e
    const/4 v0, 0x0

    :goto_14
    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isRcsRegistered(IZ)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 471
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->RCS_ICON_NAME_DUAL:[Ljava/lang/String;

    const/4 v14, 0x2

    aget-object v0, v0, v14

    const/4 v14, 0x0

    invoke-virtual {v1, v15, v0, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconSlot(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    .line 474
    :cond_2f
    const-string/jumbo v0, "stat_notify_rcs_service_avaliable"

    const/4 v14, 0x0

    invoke-virtual {v1, v15, v0, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconSlot(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_6

    goto :goto_15

    .line 477
    :catch_6
    move-exception v0

    .line 478
    .local v0, "e":Ljava/lang/SecurityException;
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 479
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_30
    :goto_15
    goto :goto_18

    .line 481
    :cond_31
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isDebuggable()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 482
    iget v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    if-nez v0, :cond_32

    const/4 v0, 0x1

    goto :goto_16

    :cond_32
    const/4 v0, 0x0

    :goto_16
    invoke-direct {v1, v0, v2}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isRcsRegistered(IZ)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 483
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsIconManager;->RCS_ICON_NAME_DUAL:[Ljava/lang/String;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    if-nez v14, :cond_33

    const/4 v14, 0x1

    goto :goto_17

    :cond_33
    const/4 v14, 0x0

    :goto_17
    aget-object v0, v0, v14

    const/4 v14, 0x0

    invoke-virtual {v1, v15, v0, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconSlot(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;->SHOW:Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;

    .line 488
    :cond_34
    :goto_18
    invoke-virtual {v1, v15, v3}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->setIconVisibility(Ljava/lang/String;Lcom/sec/internal/ims/imsservice/ImsIconManager$IconVisibility;)V

    .line 493
    if-eqz v4, :cond_3a

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 494
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->fillWifiLabel()V

    .line 495
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->checkSameVoWIFILabel()Z

    move-result v0

    .line 498
    .local v0, "isSameLabel":Z
    iget v14, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    sget v15, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne v14, v15, :cond_35

    .line 499
    sget v14, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    .local v14, "otherSlotIndex":I
    goto :goto_19

    .line 501
    .end local v14    # "otherSlotIndex":I
    :cond_35
    sget v14, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    .line 504
    .restart local v14    # "otherSlotIndex":I
    :goto_19
    if-eqz v0, :cond_39

    .line 505
    invoke-direct {v1, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isVoWIFIRegistered(I)Z

    move-result v15

    move/from16 v16, v0

    .end local v0    # "isSameLabel":Z
    .local v16, "isSameLabel":Z
    const/4 v0, -0x1

    if-nez v15, :cond_37

    if-eqz v11, :cond_36

    goto :goto_1a

    .line 507
    :cond_36
    invoke-direct {v1, v14}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->isVoWIFIRegistered(I)Z

    move-result v15

    if-nez v15, :cond_38

    if-nez v11, :cond_38

    .line 508
    const/4 v15, 0x0

    invoke-direct {v1, v0, v15}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->showWifiRegistrationSateQuickPanel(IZ)V

    goto :goto_1b

    .line 506
    :cond_37
    :goto_1a
    const/4 v15, 0x1

    invoke-direct {v1, v0, v15}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->showWifiRegistrationSateQuickPanel(IZ)V

    .line 510
    :cond_38
    :goto_1b
    return-void

    .line 512
    .end local v16    # "isSameLabel":Z
    .restart local v0    # "isSameLabel":Z
    :cond_39
    move/from16 v16, v0

    .end local v0    # "isSameLabel":Z
    .restart local v16    # "isSameLabel":Z
    iget v0, v1, Lcom/sec/internal/ims/imsservice/ImsIconManager;->mPhoneId:I

    invoke-direct {v1, v0, v11}, Lcom/sec/internal/ims/imsservice/ImsIconManager;->showWifiRegistrationSateQuickPanel(IZ)V

    .line 514
    .end local v14    # "otherSlotIndex":I
    .end local v16    # "isSameLabel":Z
    :cond_3a
    return-void
.end method
