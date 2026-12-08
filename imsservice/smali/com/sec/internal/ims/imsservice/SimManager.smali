.class public Lcom/sec/internal/ims/imsservice/SimManager;
.super Landroid/os/Handler;
.source "SimManager.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/ISimManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;,
        Lcom/sec/internal/ims/imsservice/SimManager$AkaEventReceiver;,
        Lcom/sec/internal/ims/imsservice/SimManager$AuthRequest;,
        Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;,
        Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;,
        Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;
    }
.end annotation


# static fields
.field private static final DELAYED_ISIM_LOAD:Ljava/lang/String; = "DELAYED_ISIM_LOAD"

.field protected static final EVENT_DDS_CHANGED:I = 0x6

.field private static final EVENT_LOAD_MNOMAP:I = 0x8

.field protected static final EVENT_SIM_REFRESH:I = 0x3

.field protected static final EVENT_SIM_STATE_CHANGED:I = 0x1

.field protected static final EVENT_SOFTPHONE_AUTH_FAILED:I = 0x5

.field protected static final EVENT_UICC_CHANGED:I = 0x2

.field public static final IMSCSCSETTINGS_CSC:I = 0x1

.field public static final IMSCSCSETTINGS_DEFAULT:I = 0x2

.field public static final IMSCSCSETTINGS_NONE:I = 0x0

.field public static final IMSCSCSETTINGS_SIMMOBILITY:I = 0x3

.field public static final KEY_CSC_IMSSETTINGS_TYPE:Ljava/lang/String; = "CscImsSettings"

.field public static final KEY_GLOBALGC_ENABLED:Ljava/lang/String; = "globalgcenabled"

.field public static final KEY_HAS_SIM:Ljava/lang/String; = "hassim"

.field public static final KEY_IMSI:Ljava/lang/String; = "imsi"

.field public static final KEY_MNO_NAME:Ljava/lang/String; = "mnoname"

.field public static final KEY_MVNO_NAME:Ljava/lang/String; = "mvnoname"

.field public static final KEY_NW_NAME:Ljava/lang/String; = "NetworkName"

.field private static final LOG_TAG:Ljava/lang/String; = "SimManager"

.field private static final OMCNW_CODE_PROPERTY:Ljava/lang/String; = "ro.csc.omcnw_code"

.field private static final OMCNW_CODE_PROPERTY2:Ljava/lang/String; = "ro.csc.omcnw_code2"

.field private static final OMC_CODE_PROPERTY:Ljava/lang/String; = "ro.csc.sales_code"

.field private static final PHONE_ON_KEY:[Ljava/lang/String;

.field protected static final PROPERTY_HAS_ISIM:Ljava/lang/String; = "ril.hasisim"

.field private static final SMF_MNONAME_PROP:Ljava/lang/String; = "sys.smf.mnoname"

.field private static final SOFTPHONE_OPERATOR_CODE:Ljava/lang/String; = "310999"

.field private static final URI_UPDATE_MNO:Landroid/net/Uri;

.field private static mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap; = null

.field private static final sInteractAcrossUsersFullPermission:Ljava/lang/String; = "android.permission.INTERACT_ACROSS_USERS_FULL"


# instance fields
.field private OMCNW_CODE:Ljava/lang/String;

.field private OMC_CODE:Ljava/lang/String;

.field private final mAkaEventReceiver:Lcom/sec/internal/ims/imsservice/SimManager$AkaEventReceiver;

.field private final mContext:Landroid/content/Context;

.field private final mDDSIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mDevMno:Lcom/sec/internal/ims/util/Mno;

.field private final mEventListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/ISimEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mHighestPriorityEhplmn:Ljava/lang/String;

.field private mImsi:Ljava/lang/String;

.field private mImsiFromImpi:Ljava/lang/String;

.field private mIsCrashSimEvent:Z

.field private mIsGuestMode:Z

.field private mIsOutBoundSIM:Z

.field private mIsRefresh:Z

.field private mIsimLoaded:Z

.field private mLabSimCard:Z

.field private mLastImsi:Ljava/lang/String;

.field private mMnoInfo:Landroid/content/ContentValues;

.field private final mMultiUserReceiver:Landroid/content/BroadcastReceiver;

.field private mNetMno:Lcom/sec/internal/ims/util/Mno;

.field private mNetworkMode:I

.field private mOperatorFromImpi:Ljava/lang/String;

.field private mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

.field private mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private final mSimIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mSimMno:Lcom/sec/internal/ims/util/Mno;

.field private mSimMnoName:Ljava/lang/String;

.field private final mSimReadyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSimRefreshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mSimRemovedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mSimSlot:I

.field private mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

.field private final mSimStateChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

.field private mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

.field private mSubscriptionId:I

.field private final mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private final mUiccChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private notifySimReadyAlreadyDone:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 112
    nop

    .line 113
    const-string v0, "content://com.sec.ims.settings/mno"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManager;->URI_UPDATE_MNO:Landroid/net/Uri;

    .line 145
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    .line 2276
    const-string/jumbo v0, "phone1_on"

    const-string/jumbo v1, "phone2_on"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManager;->PHONE_ON_KEY:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;ILandroid/telephony/SubscriptionInfo;Lcom/sec/internal/ims/util/os/ITelephonyManager;)V
    .locals 10
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "simSlot"    # I
    .param p4, "subInfo"    # Landroid/telephony/SubscriptionInfo;
    .param p5, "tm"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 214
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 81
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 82
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 83
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    .line 84
    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mLastImsi:Ljava/lang/String;

    .line 85
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsRefresh:Z

    .line 86
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsCrashSimEvent:Z

    .line 87
    const-string v3, ""

    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mHighestPriorityEhplmn:Ljava/lang/String;

    .line 133
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsGuestMode:Z

    .line 134
    new-instance v4, Lcom/sec/internal/ims/imsservice/SimManager$AkaEventReceiver;

    invoke-direct {v4, p0, v2}, Lcom/sec/internal/ims/imsservice/SimManager$AkaEventReceiver;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;Lcom/sec/internal/ims/imsservice/SimManager$1;)V

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mAkaEventReceiver:Lcom/sec/internal/ims/imsservice/SimManager$AkaEventReceiver;

    .line 135
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReadyAlreadyDone:Z

    .line 136
    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mImsi:Ljava/lang/String;

    .line 139
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 140
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    .line 141
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 142
    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 143
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    .line 144
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mLabSimCard:Z

    .line 148
    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetworkMode:I

    .line 294
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 295
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 296
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    .line 297
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsOutBoundSIM:Z

    .line 299
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimReadyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 300
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mUiccChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 301
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRefreshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 302
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRemovedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 303
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStateChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 305
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mEventListeners:Ljava/util/List;

    .line 1667
    new-instance v0, Lcom/sec/internal/ims/imsservice/SimManager$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/SimManager$1;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 1724
    new-instance v0, Lcom/sec/internal/ims/imsservice/SimManager$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/SimManager$2;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mDDSIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 1756
    new-instance v0, Lcom/sec/internal/ims/imsservice/SimManager$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/SimManager$3;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMultiUserReceiver:Landroid/content/BroadcastReceiver;

    .line 215
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "SimManager"

    const/16 v2, 0x64

    const/4 v3, 0x1

    invoke-direct {v0, p2, v1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;IZ)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 217
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    .line 218
    iput p3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 219
    iput-object p5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subId: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", info: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    if-eqz p4, :cond_0

    .line 223
    invoke-virtual {p4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 224
    invoke-virtual {p0, p4}, Lcom/sec/internal/ims/imsservice/SimManager;->setSubscriptionInfo(Landroid/telephony/SubscriptionInfo;)V

    .line 228
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 229
    .local v0, "simFilter":Landroid/content/IntentFilter;
    const-string v2, "com.samsung.action.SIM_ICCID_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 230
    const-string v2, "com.android.intent.isim_refresh"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 231
    const-string v2, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 232
    const-string v2, "android.intent.action.ISIM_LOADED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 234
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 237
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DSDS_SI_DDS"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 238
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 239
    .local v2, "ddsFilter":Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 240
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mDDSIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 243
    .end local v2    # "ddsFilter":Landroid/content/IntentFilter;
    :cond_1
    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {p2, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_2

    .line 246
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 247
    .local v2, "mumFilter":Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.USER_BACKGROUND"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 248
    const-string v3, "android.intent.action.USER_FOREGROUND"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 249
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMultiUserReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 252
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 253
    .local v3, "akaFilter":Landroid/content/IntentFilter;
    const-string v4, "com.sec.imsservice.AKA_CHALLENGE_COMPLETE"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 254
    const-string v4, "com.sec.imsservice.AKA_CHALLENGE_FAILED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 255
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mAkaEventReceiver:Lcom/sec/internal/ims/imsservice/SimManager$AkaEventReceiver;

    sget-object v6, Lcom/sec/ims/extensions/ContextExt;->ALL:Landroid/os/UserHandle;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, v3

    invoke-static/range {v4 .. v9}, Lcom/sec/ims/extensions/ContextExt;->registerReceiverAsUser(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 260
    .end local v2    # "mumFilter":Landroid/content/IntentFilter;
    .end local v3    # "akaFilter":Landroid/content/IntentFilter;
    :cond_2
    const-string/jumbo v2, "unknown"

    const-string/jumbo v3, "ro.csc.sales_code"

    invoke-static {v3, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    .line 262
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 263
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 266
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simSlot(["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] OMC_CODE(create): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", mDevMno: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 268
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 266
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 271
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getOmcVersion()D

    move-result-wide v2

    .line 272
    .local v2, "omcVer":D
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OMC version : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    const-wide/high16 v4, 0x4014000000000000L    # 5.0

    cmpl-double v4, v2, v4

    const-string/jumbo v5, "ro.csc.omcnw_code"

    if-ltz v4, :cond_5

    .line 275
    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    if-nez v4, :cond_4

    .line 276
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    goto :goto_0

    .line 278
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    const-string/jumbo v5, "ro.csc.omcnw_code2"

    invoke-static {v5, v4}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    goto :goto_0

    .line 281
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v5, v4}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    .line 284
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    .line 285
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "simSlot["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "] OMCNW_CODE(create): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", mNetMno: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    .line 287
    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 285
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 288
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    iput-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 290
    const-string v4, "init mno map"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->sendEmptyMessage(I)Z

    .line 292
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/SimManager;)Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 77
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/SimManager;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SimManager;
    .param p1, "x1"    # Ljava/lang/String;

    .line 77
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/SimManager;->onSoftphoneAuthDone(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/SimManager;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 77
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    return v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/SimManager;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 77
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    return v0
.end method

.method static synthetic access$402(Lcom/sec/internal/ims/imsservice/SimManager;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SimManager;
    .param p1, "x1"    # I

    .line 77
    iput p1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    return p1
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/imsservice/SimManager;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 77
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsGuestMode:Z

    return v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/imsservice/SimManager;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SimManager;
    .param p1, "x1"    # Z

    .line 77
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsGuestMode:Z

    return p1
.end method

.method private checkOutBoundSIM()Z
    .locals 4

    .line 491
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "SimManager"

    if-eqz v0, :cond_0

    .line 492
    const-string v0, "isOutboundSim, SIM not ready"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    return v1

    .line 496
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    .line 497
    .local v0, "operator":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isLabSimCard()Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "45001"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 501
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-static {v1, p0}, Lcom/sec/internal/ims/util/CscParser;->getNetworkNames(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v1

    return v1

    .line 498
    :cond_2
    :goto_0
    const-string v3, "isOutboundSim, GCF mode, LabSim card/ Test Bed SIM inserted."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    return v1
.end method

.method private getISimDataValidity()I
    .locals 10

    .line 650
    const/4 v0, 0x0

    .line 651
    .local v0, "isimValidity":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpi(I)Ljava/lang/String;

    move-result-object v1

    .line 652
    .local v1, "impi":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimDomain(I)Ljava/lang/String;

    move-result-object v2

    .line 653
    .local v2, "homedomainName":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpu(I)[Ljava/lang/String;

    move-result-object v3

    .line 656
    .local v3, "impuList":[Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty([Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "isIsimDataValid: "

    const-string v6, "SimManager"

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    if-nez v4, :cond_0

    goto :goto_0

    .line 661
    :cond_0
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v4, v7}, Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;->getImpuFromList(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    .line 664
    .local v4, "impu":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidImpu(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 665
    sget-object v7, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->IMPU_INVALID:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->getValue()I

    move-result v7

    or-int/2addr v0, v7

    .line 666
    iget v7, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->IMPU_INVALID:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 657
    .end local v4    # "impu":Ljava/lang/String;
    :cond_1
    :goto_0
    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->IMPU_NOT_EXISTS:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->getValue()I

    move-result v4

    or-int/2addr v0, v4

    .line 658
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->IMPU_NOT_EXISTS:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    :cond_2
    :goto_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 671
    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->IMPI_NOT_EXIST:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->getValue()I

    move-result v4

    or-int/2addr v0, v4

    .line 672
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->IMPI_NOT_EXIST:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    :cond_3
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 676
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v7, :cond_4

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mHighestPriorityEhplmn:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 677
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v6, "Allow empty EF_HOMEDOMAIN only when the EHPLMN is available"

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    goto :goto_2

    .line 680
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->HOME_DOMAIN_NOT_EXIST:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->getValue()I

    move-result v4

    or-int/2addr v0, v4

    .line 681
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;->HOME_DOMAIN_NOT_EXIST:Lcom/sec/internal/ims/imsservice/SimManager$ISIM_VALIDITY;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    :cond_5
    :goto_2
    return v0
.end method

.method private getMnoNameWithoutGcExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .line 2299
    move-object v0, p1

    .line 2300
    .local v0, "mnoname":Ljava/lang/String;
    sget-char v1, Lcom/sec/internal/ims/util/Mno;->GC_DELIMITER:C

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 2301
    .local v1, "delimiterPos":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 2302
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2304
    :cond_0
    return-object v0
.end method

.method private getSimDataAdaptor()Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;
    .locals 2

    .line 343
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 345
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    .line 346
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorTmoUs;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorTmoUs;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 347
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 348
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorAtt;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorAtt;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 349
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    .line 350
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorTestBed;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorTestBed;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 351
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    .line 352
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorVzw;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorVzw;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 353
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_4

    .line 354
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorGcf;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorGcf;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 355
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_5

    .line 356
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorKddi;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 357
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_6

    .line 358
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorCmcc;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorCmcc;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 359
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_7

    .line 360
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorSpr;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorSpr;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 361
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_8

    .line 362
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorUsc;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorUsc;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1

    .line 364
    :cond_8
    new-instance v1, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SimDataAdaptorBase;-><init>(Lcom/sec/internal/ims/imsservice/SimManager;)V

    return-object v1
.end method

.method private getSimMobilityRcsSettings(Ljava/util/List;)Landroid/content/ContentValues;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/settings/ImsProfile;",
            ">;)",
            "Landroid/content/ContentValues;"
        }
    .end annotation

    .line 843
    .local p1, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 844
    .local v0, "rcsSettings":Landroid/content/ContentValues;
    const/4 v1, 0x0

    .line 845
    .local v1, "isEnableRcs":Z
    const/4 v2, 0x0

    .line 847
    .local v2, "isEnableRcsChat":Z
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/settings/ImsProfile;

    .line 848
    .local v4, "p":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 849
    const/4 v1, 0x1

    .line 850
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcsChat()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 851
    const/4 v2, 0x1

    goto :goto_1

    .line 855
    .end local v4    # "p":Lcom/sec/ims/settings/ImsProfile;
    :cond_0
    goto :goto_0

    .line 856
    :cond_1
    :goto_1
    const/4 v3, 0x1

    const-string v4, "SimManager"

    if-eqz v1, :cond_2

    .line 857
    iget v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v6, "getSimMobilityRcsSettings: isEnableRcs true"

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 858
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const-string v6, "EnableRCS"

    invoke-virtual {v0, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 860
    :cond_2
    if-eqz v2, :cond_3

    .line 861
    iget v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v6, "getSimMobilityRcsSettings: isEnableRcsChat true"

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 862
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "EnableRCSchat"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 865
    :cond_3
    return-object v0
.end method

.method public static getVSimOperator()Ljava/lang/String;
    .locals 1

    .line 622
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSoftphoneEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 623
    const-string v0, "310999"

    return-object v0

    .line 625
    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method private isISimAppLoaded()Z
    .locals 5

    .line 483
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimState()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-ne v0, v2, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v0

    if-ltz v0, :cond_2

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isISimAppPresent()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 484
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const/4 v3, 0x1

    const-string v4, "block_regi_on_invalid_isim"

    invoke-static {v0, v2, v4, v3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 485
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isISimDataValid()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move v1, v3

    .line 484
    :cond_1
    return v1

    .line 487
    :cond_2
    return v1
.end method

.method private isISimAppPresent()Z
    .locals 5

    .line 527
    const-string v0, ""

    .line 528
    .local v0, "strHasIsim":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotCount()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 529
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    const/4 v3, 0x5

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getAidForAppType(I)Ljava/lang/String;

    move-result-object v1

    .line 530
    .local v1, "aid":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 531
    return v2

    .line 533
    .end local v1    # "aid":Ljava/lang/String;
    :cond_0
    nop

    .line 537
    const/4 v1, 0x0

    return v1

    .line 534
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string/jumbo v3, "ril.hasisim"

    const-string v4, "0"

    invoke-interface {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 535
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method private isMnoHasGcBlockExtension(Ljava/lang/String;)Z
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 2308
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GC_BLOCK_EXTENSION:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isMultiSimSupported()Z
    .locals 2

    .line 1899
    const-string/jumbo v0, "persist.radio.multisim.config"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1900
    .local v0, "sp":Ljava/lang/String;
    const-string v1, "dsds"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "dsda"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method private isSimSettingEnable()Ljava/lang/Boolean;
    .locals 4

    .line 2278
    const/4 v0, 0x1

    .line 2279
    .local v0, "simEnable":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager;->PHONE_ON_KEY:[Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    aget-object v2, v2, v3

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    move v0, v3

    .line 2280
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1
.end method

.method public static isValidImpu(Ljava/lang/String;)Z
    .locals 3
    .param p0, "impu"    # Ljava/lang/String;

    .line 689
    invoke-static {p0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 690
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v1

    sget-object v2, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v1, v2, :cond_0

    .line 691
    const/4 v1, 0x1

    return v1

    .line 694
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid impu : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SimManager"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 695
    const/4 v1, 0x0

    return v1
.end method

.method static synthetic lambda$setSubscriptionInfo$0(Ljava/lang/String;)Z
    .locals 2
    .param p0, "e"    # Ljava/lang/String;

    .line 1800
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private mnoInfoSummary()V
    .locals 16

    .line 1491
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0x32

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 1493
    .local v1, "summary":Ljava/lang/StringBuffer;
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v3, ""

    const-string v4, "NetworkName"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getStringValue(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1495
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v4, 0x0

    const-string v5, "EnableIMS"

    invoke-static {v2, v5, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    const-string v5, "T"

    const-string v6, "F"

    if-eqz v2, :cond_0

    move-object v2, v5

    goto :goto_0

    :cond_0
    move-object v2, v6

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1496
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v7, "EnableVoLTE"

    invoke-static {v2, v7, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, v5

    goto :goto_1

    :cond_1
    move-object v2, v6

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1497
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v7, "EnableVoiceoverWIFI"

    invoke-static {v2, v7, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v2, v5

    goto :goto_2

    :cond_2
    move-object v2, v6

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1498
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v7, "EnableSMSoverIP"

    invoke-static {v2, v7, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v2, v5

    goto :goto_3

    :cond_3
    move-object v2, v6

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1499
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v7, "SS_CSFBwithIMSerror"

    invoke-static {v2, v7, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    move-object v2, v5

    goto :goto_4

    :cond_4
    move-object v2, v6

    :goto_4
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1500
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v7, "EnableRCS"

    invoke-static {v2, v7, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object v2, v5

    goto :goto_5

    :cond_5
    move-object v2, v6

    :goto_5
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1501
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v7, "EnableRCSchat"

    invoke-static {v2, v7, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_6

    :cond_6
    move-object v5, v6

    :goto_6
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1504
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v5, "Voice_Domain_Preference_EUTRAN"

    invoke-static {v2, v5, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getStringValue(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x3

    const/4 v7, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x1

    sparse-switch v5, :sswitch_data_0

    :cond_7
    goto :goto_7

    :sswitch_0
    const-string v5, "CSVoiceOnly"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v4

    goto :goto_8

    :sswitch_1
    const-string v5, "IMSPSVoicePreferred"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v8

    goto :goto_8

    :sswitch_2
    const-string v5, "CSVoicePreferred"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v9

    goto :goto_8

    :sswitch_3
    const-string v5, "IMSPSVoiceOnly"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v6

    goto :goto_8

    :goto_7
    move v2, v7

    :goto_8
    const-string v5, "4"

    const-string v10, "3"

    const-string v11, "2"

    const-string v12, "1"

    const-string v13, "?"

    if-eqz v2, :cond_b

    if-eq v2, v9, :cond_a

    if-eq v2, v8, :cond_9

    if-eq v2, v6, :cond_8

    .line 1518
    invoke-virtual {v1, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_9

    .line 1515
    :cond_8
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1516
    goto :goto_9

    .line 1512
    :cond_9
    invoke-virtual {v1, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1513
    goto :goto_9

    .line 1509
    :cond_a
    invoke-virtual {v1, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1510
    goto :goto_9

    .line 1506
    :cond_b
    invoke-virtual {v1, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1507
    nop

    .line 1520
    :goto_9
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v14, "Emregencycall_Domain"

    invoke-static {v2, v14, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getStringValue(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1521
    .local v2, "eDomain":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 1522
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v15, "Emergencycall_Domain"

    invoke-static {v14, v15, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getStringValue(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1524
    :cond_c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v14

    const/16 v15, 0x870

    const-string v4, "PS"

    const-string v6, "CS"

    if-eq v14, v15, :cond_f

    const/16 v15, 0xa03

    if-eq v14, v15, :cond_e

    :cond_d
    goto :goto_a

    :cond_e
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d

    const/4 v14, 0x0

    goto :goto_b

    :cond_f
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d

    move v14, v9

    goto :goto_b

    :goto_a
    move v14, v7

    :goto_b
    if-eqz v14, :cond_11

    if-eq v14, v9, :cond_10

    .line 1532
    invoke-virtual {v1, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_c

    .line 1529
    :cond_10
    const-string v14, "0"

    invoke-virtual {v1, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1530
    goto :goto_c

    .line 1526
    :cond_11
    invoke-virtual {v1, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1527
    nop

    .line 1534
    :goto_c
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v15, "SS_Domain_Preference"

    invoke-static {v14, v15, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getStringValue(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    move-result v15

    sparse-switch v15, :sswitch_data_1

    :cond_12
    goto :goto_d

    :sswitch_4
    const-string v15, "PS_ALWAYS"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    move v14, v9

    goto :goto_e

    :sswitch_5
    const-string v15, "PS_ONLY_VOLTEREGIED"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    const/4 v14, 0x5

    goto :goto_e

    :sswitch_6
    const-string v15, "PSCS"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    const/4 v14, 0x4

    goto :goto_e

    :sswitch_7
    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    const/4 v14, 0x0

    goto :goto_e

    :sswitch_8
    invoke-virtual {v14, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    move v14, v8

    goto :goto_e

    :sswitch_9
    const-string v15, "PS_ONLY_PSREGIED"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    const/4 v14, 0x6

    goto :goto_e

    :sswitch_a
    const-string v15, "CS_ALWAYS"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    const/4 v14, 0x3

    goto :goto_e

    :goto_d
    move v14, v7

    :goto_e
    packed-switch v14, :pswitch_data_0

    .line 1551
    invoke-virtual {v1, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_f

    .line 1548
    :pswitch_0
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1549
    goto :goto_f

    .line 1545
    :pswitch_1
    invoke-virtual {v1, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1546
    goto :goto_f

    .line 1541
    :pswitch_2
    invoke-virtual {v1, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1542
    goto :goto_f

    .line 1537
    :pswitch_3
    invoke-virtual {v1, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1538
    nop

    .line 1553
    :goto_f
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v14, "SS_PS_Control_Preference"

    invoke-static {v5, v14, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getStringValue(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v14

    const/16 v15, 0xa9f

    if-eq v14, v15, :cond_16

    const v15, 0x140ba

    if-eq v14, v15, :cond_15

    const v15, 0x29045a

    if-eq v14, v15, :cond_14

    :cond_13
    goto :goto_10

    :cond_14
    const-string v14, "XCAP"

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    const/4 v5, 0x0

    goto :goto_11

    :cond_15
    const-string v14, "SIP"

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    move v5, v8

    goto :goto_11

    :cond_16
    const-string v14, "UT"

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    move v5, v9

    goto :goto_11

    :goto_10
    move v5, v7

    :goto_11
    if-eqz v5, :cond_18

    if-eq v5, v9, :cond_18

    if-eq v5, v8, :cond_17

    .line 1562
    invoke-virtual {v1, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_12

    .line 1559
    :cond_17
    invoke-virtual {v1, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1560
    goto :goto_12

    .line 1556
    :cond_18
    const-string v5, "0"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1557
    nop

    .line 1564
    :goto_12
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v14, "USSD_Domain_Preference"

    invoke-static {v5, v14, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getStringValue(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/16 v14, 0x870

    if-eq v5, v14, :cond_1c

    const/16 v6, 0xa03

    if-eq v5, v6, :cond_1b

    const v4, 0x259db3

    if-eq v5, v4, :cond_1a

    :cond_19
    goto :goto_13

    :cond_1a
    const-string v4, "PSCS"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    move v7, v8

    goto :goto_13

    :cond_1b
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    const/4 v7, 0x0

    goto :goto_13

    :cond_1c
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    move v7, v9

    :goto_13
    if-eqz v7, :cond_1f

    if-eq v7, v9, :cond_1e

    if-eq v7, v8, :cond_1d

    .line 1575
    invoke-virtual {v1, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_14

    .line 1572
    :cond_1d
    invoke-virtual {v1, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1573
    goto :goto_14

    .line 1569
    :cond_1e
    invoke-virtual {v1, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1570
    goto :goto_14

    .line 1566
    :cond_1f
    invoke-virtual {v1, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1567
    nop

    .line 1577
    :goto_14
    const v3, 0x1000000e

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1578
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x65c5b9d4 -> :sswitch_3
        -0x41c52c01 -> :sswitch_2
        0x1f2cf601 -> :sswitch_1
        0x665d216e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x6f62e342 -> :sswitch_a
        -0x48b91492 -> :sswitch_9
        0x870 -> :sswitch_8
        0xa03 -> :sswitch_7
        0x259db3 -> :sswitch_6
        0x145e47c1 -> :sswitch_5
        0x1816bfcb -> :sswitch_4
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private needImsUpUknownState()Ljava/lang/Boolean;
    .locals 3

    .line 2284
    const-string/jumbo v0, "unknown"

    const-string/jumbo v1, "ro.csc.sales_code"

    invoke-static {v1, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    .line 2285
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    .line 2286
    .local v1, "salesCodeMno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2287
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2289
    :cond_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->needImsUpUknownState(Lcom/sec/internal/ims/util/Mno;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private needImsUpUknownState(Lcom/sec/internal/ims/util/Mno;)Ljava/lang/Boolean;
    .locals 2
    .param p1, "salesCodeMno"    # Lcom/sec/internal/ims/util/Mno;

    .line 2293
    const-string/jumbo v0, "ro.boot.hardware"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "qcom"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 2294
    .local v0, "isQcom":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimSettingEnable()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/util/Mno;->isAus()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1
.end method

.method private notifySimReady(Ljava/lang/String;)V
    .locals 6
    .param p1, "operator"    # Ljava/lang/String;

    .line 387
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifySimReady: state ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",NOTI SIM EVT"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x1000001f

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 389
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReadyAlreadyDone:Z

    .line 391
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.samsung.ims.action.onsimloaded"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 392
    .local v1, "intent":Landroid/content/Intent;
    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 393
    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v3, "SimManager"

    const-string/jumbo v4, "send ACTION_IMS_ON_SIMLOADED"

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 394
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/config/ImsUtil;->sendBroadcast(Landroid/content/Context;Landroid/content/Intent;)V

    .line 397
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 399
    .local v0, "absent":Z
    :goto_0
    if-nez v0, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v3, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 401
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    if-eqz v2, :cond_3

    .line 402
    invoke-interface {v2, p1}, Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;->needHandleLoadedAgain(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 403
    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SIM READY by needHandleLoadedAgain: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SimManager"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 404
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimReadyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_2

    .line 400
    :cond_2
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimReadyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 408
    :cond_3
    :goto_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mEventListeners:Ljava/util/List;

    monitor-enter v2

    .line 409
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mEventListeners:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/ISimEventListener;

    .line 410
    .local v4, "listener":Lcom/sec/internal/ims/imsservice/ISimEventListener;
    iget v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v4, v5, v0}, Lcom/sec/internal/ims/imsservice/ISimEventListener;->onReady(IZ)V

    .line 411
    .end local v4    # "listener":Lcom/sec/internal/ims/imsservice/ISimEventListener;
    goto :goto_3

    .line 412
    :cond_4
    monitor-exit v2

    .line 413
    return-void

    .line 412
    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method private notifySimRefresh()V
    .locals 2

    .line 438
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRefreshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 439
    return-void
.end method

.method private notifySimRemoved()V
    .locals 2

    .line 453
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRemovedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 454
    return-void
.end method

.method private notifySimStateChanged()V
    .locals 2

    .line 465
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStateChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 466
    return-void
.end method

.method private notifyUiccChanged()V
    .locals 1

    .line 423
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mUiccChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyRegistrants()V

    .line 424
    return-void
.end method

.method private onDDSChanged(I)V
    .locals 2
    .param p1, "defaultPhoneId"    # I

    .line 1749
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->INVALID_ISIM:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v0, v1, :cond_1

    .line 1752
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateMno()V

    .line 1754
    :cond_1
    return-void
.end method

.method private onSimNotReady()V
    .locals 3

    .line 1619
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string/jumbo v2, "onSimNotReady"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1620
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] onSimNotReady"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1621
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    .line 1622
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    .line 1623
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReadyAlreadyDone:Z

    .line 1624
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 1626
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimRemoved()V

    .line 1627
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->clearCache()V

    .line 1628
    return-void
.end method

.method private onSimRefresh()V
    .locals 3

    .line 1585
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string/jumbo v2, "onSimRefresh"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1586
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",SIM REFRESH"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x1000000f

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1587
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "simSlot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] onSimRefresh"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1588
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    .line 1589
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    .line 1590
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReadyAlreadyDone:Z

    .line 1591
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 1596
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsRefresh:Z

    if-nez v0, :cond_0

    .line 1597
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsRefresh:Z

    .line 1598
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimRefresh()V

    .line 1601
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->clearCache()V

    .line 1602
    return-void
.end method

.method private onSimRemoved()V
    .locals 3

    .line 1609
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string/jumbo v2, "onSimRemoved:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1610
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    .line 1611
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReadyAlreadyDone:Z

    .line 1612
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 1614
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimRemoved()V

    .line 1615
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->clearCache()V

    .line 1616
    return-void
.end method

.method private onSimStateChange(Ljava/lang/String;)V
    .locals 38
    .param p1, "iccState"    # Ljava/lang/String;

    .line 869
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, ""

    .line 870
    .local v2, "lastMno":Ljava/lang/String;
    const/4 v3, 0x0

    .line 871
    .local v3, "operator":Ljava/lang/String;
    const/4 v4, 0x0

    .line 872
    .local v4, "imsi":Ljava/lang/String;
    const/4 v5, 0x0

    .line 873
    .local v5, "changed":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManager;->isMultiSimSupported()Z

    move-result v6

    .line 874
    .local v6, "isMultiSim":Z
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getOmcVersion()D

    move-result-wide v7

    .line 876
    .local v7, "omcVer":D
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 878
    iget v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "onSimStateChange: ["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "], operator: ["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "]"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "SimManager"

    invoke-static {v11, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 880
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 881
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_0

    move-object v10, v3

    goto :goto_0

    :cond_0
    const-string v10, "N/A"

    :goto_0
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ",EVT:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 880
    const/high16 v10, 0x10000000

    invoke-static {v10, v9}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 884
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v9

    const-string v10, "LOADED"

    const-string v12, "CscImsSettings"

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eqz v9, :cond_3

    .line 885
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    if-nez v9, :cond_1

    .line 886
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimDataAdaptor()Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    move-result-object v9

    iput-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    .line 887
    const-string v9, "Enable virtual SIM"

    invoke-static {v11, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 888
    sget-object v9, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {v0, v9}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    .line 889
    iput-boolean v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    .line 890
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 891
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v10, "VSIM LOADED"

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 892
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReady(Ljava/lang/String;)V

    goto :goto_1

    .line 893
    :cond_1
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 894
    const-string v9, "Update SubId"

    invoke-static {v11, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-static {v9}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v9

    iget v10, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 896
    invoke-virtual {v9, v10}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v9

    .line 897
    .local v9, "subInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v9, :cond_2

    .line 898
    invoke-static {v9}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->notifySubscriptionIdChanged(Landroid/telephony/SubscriptionInfo;)V

    .line 901
    .end local v9    # "subInfo":Landroid/telephony/SubscriptionInfo;
    :cond_2
    :goto_1
    return-void

    .line 904
    :cond_3
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string/jumbo v15, "ro.csc.omcnw_code"

    const-string/jumbo v14, "sys.smf.mnoname"

    const-string v13, ", mDevMno: "

    move-object/from16 v16, v2

    .end local v2    # "lastMno":Ljava/lang/String;
    .local v16, "lastMno":Ljava/lang/String;
    const-string/jumbo v2, "ro.csc.sales_code"

    move-object/from16 v17, v4

    .end local v4    # "imsi":Ljava/lang/String;
    .local v17, "imsi":Ljava/lang/String;
    const-string v4, "hassim"

    move/from16 v18, v5

    .end local v5    # "changed":Z
    .local v18, "changed":Z
    const-string v5, "mvnoname"

    move/from16 v19, v6

    .end local v6    # "isMultiSim":Z
    .local v19, "isMultiSim":Z
    const-string v6, "mnoname"

    const-string/jumbo v1, "unknown"

    move-object/from16 v20, v12

    const-string/jumbo v12, "simSlot["

    if-eqz v9, :cond_2b

    .line 905
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    move-object/from16 v21, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v22, v6

    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "] LOADED : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 906
    const/4 v5, 0x1

    invoke-virtual {v0, v5, v10}, Lcom/sec/internal/ims/imsservice/SimManager;->removeMessages(ILjava/lang/Object;)V

    .line 907
    sget-object v5, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {v0, v5}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    move-result v5

    .line 908
    .end local v18    # "changed":Z
    .restart local v5    # "changed":Z
    if-nez v5, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v6

    if-nez v6, :cond_4

    .line 909
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mLastImsi:Ljava/lang/String;

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move/from16 v18, v5

    .end local v5    # "changed":Z
    .restart local v18    # "changed":Z
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v5

    invoke-interface {v9, v5}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 910
    const/4 v5, 0x1

    move/from16 v18, v5

    .end local v18    # "changed":Z
    .restart local v5    # "changed":Z
    goto :goto_2

    .line 908
    :cond_4
    move/from16 v18, v5

    .line 913
    .end local v5    # "changed":Z
    .restart local v18    # "changed":Z
    :cond_5
    :goto_2
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    if-eqz v5, :cond_6

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;->needHandleLoadedAgain(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 914
    const/4 v5, 0x1

    .end local v18    # "changed":Z
    .restart local v5    # "changed":Z
    goto :goto_3

    .line 917
    .end local v5    # "changed":Z
    .restart local v18    # "changed":Z
    :cond_6
    move/from16 v5, v18

    .end local v18    # "changed":Z
    .restart local v5    # "changed":Z
    :goto_3
    if-eqz v5, :cond_2a

    .line 918
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    move-object v9, v4

    move/from16 v18, v5

    .end local v5    # "changed":Z
    .restart local v18    # "changed":Z
    if-nez v6, :cond_29

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v4, 0x5

    if-ge v6, v4, :cond_7

    move-wide/from16 v36, v7

    move-object v4, v10

    move-object v8, v11

    goto/16 :goto_12

    .line 928
    :cond_7
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v4

    iget v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 929
    invoke-virtual {v4, v5}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoForSimSlotIndex(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v4

    .line 931
    .local v4, "subInfo":Landroid/telephony/SubscriptionInfo;
    if-nez v4, :cond_8

    .line 932
    iget v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string/jumbo v2, "onSimStateChange:[LOADED] subInfo is not created yet. retry in 1 sec."

    invoke-static {v11, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 934
    const v1, 0x10000002

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",NO SUBINFO"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 935
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 936
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v10}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v5, 0x3e8

    invoke-virtual {v0, v1, v5, v6}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 938
    return-void

    .line 941
    :cond_8
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->notifySubscriptionIdChanged(Landroid/telephony/SubscriptionInfo;)V

    .line 942
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->setSubscriptionInfo(Landroid/telephony/SubscriptionInfo;)V

    .line 944
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v5

    .line 945
    .end local v17    # "imsi":Ljava/lang/String;
    .local v5, "imsi":Ljava/lang/String;
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-object/from16 v25, v4

    .end local v4    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .local v25, "subInfo":Landroid/telephony/SubscriptionInfo;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v4

    invoke-interface {v6, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpi(I)Ljava/lang/String;

    move-result-object v4

    .line 946
    .local v4, "impi":Ljava/lang/String;
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-object/from16 v26, v10

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v10

    invoke-interface {v6, v10}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getGroupIdLevel1(I)Ljava/lang/String;

    move-result-object v6

    .line 947
    .local v6, "gid1":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-object/from16 v33, v9

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v9

    invoke-interface {v10, v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object v9

    .line 948
    .local v9, "spname":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-object/from16 v34, v14

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v14

    invoke-interface {v10, v14}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getGid2(I)Ljava/lang/String;

    move-result-object v10

    .line 950
    .local v10, "gid2":Ljava/lang/String;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    move-object/from16 v35, v11

    iget v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    move-object/from16 v27, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-wide/from16 v36, v7

    .end local v7    # "omcVer":D
    .local v36, "omcVer":D
    const-string v7, "imsi:"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " gid1:"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " gid2:"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " impi:"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 951
    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " spname:"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 950
    invoke-virtual {v14, v11, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 952
    if-eqz v5, :cond_28

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-gt v7, v8, :cond_9

    move-object/from16 v21, v4

    move-object/from16 v27, v6

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v8, v35

    goto/16 :goto_11

    .line 964
    :cond_9
    invoke-static {v2, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    .line 966
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 967
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 969
    :cond_a
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] OMC_CODE(loaded): "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 971
    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 969
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 973
    const-wide/high16 v1, 0x4014000000000000L    # 5.0

    cmpl-double v1, v36, v1

    if-ltz v1, :cond_c

    .line 974
    iget v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    if-nez v1, :cond_b

    .line 975
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    move-object/from16 v7, v27

    invoke-static {v7, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    goto :goto_4

    .line 977
    :cond_b
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    const-string/jumbo v2, "ro.csc.omcnw_code2"

    invoke-static {v2, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    goto :goto_4

    .line 980
    :cond_c
    move-object/from16 v7, v27

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v7, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    .line 983
    :goto_4
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    .line 984
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "] OMCNW_CODE(loaded): "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", mNetMno: "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    .line 985
    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 984
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 987
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v1

    .line 988
    .local v1, "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    if-nez v1, :cond_d

    .line 989
    iget v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string/jumbo v7, "onSimStateChanged, cscFeature is absent."

    move-object/from16 v8, v35

    invoke-static {v8, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 991
    return-void

    .line 993
    :cond_d
    move-object/from16 v8, v35

    iget v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->clear(I)V

    .line 995
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    const-string v7, "CPW"

    invoke-static {v7, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    const-string v2, "00101"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 996
    iget v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v7, "CPW and 00101 sim card, Enable GCF mode"

    invoke-static {v8, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 998
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/config/ImsUtil;->setGcfPref(Ljava/lang/Boolean;)V

    .line 1001
    :cond_e
    const/4 v2, 0x0

    .line 1002
    .local v2, "isGlobalGcEnabled":Z
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_f

    .line 1003
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    iput-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1004
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    goto/16 :goto_7

    .line 1006
    :cond_f
    sget-object v7, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    if-nez v7, :cond_10

    .line 1007
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v13, "mnomap is empty"

    invoke-virtual {v7, v11, v13}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1008
    new-instance v7, Lcom/sec/internal/ims/imsservice/MnoMap;

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-direct {v7, v11, v13}, Lcom/sec/internal/ims/imsservice/MnoMap;-><init>(Landroid/content/Context;I)V

    sput-object v7, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    .line 1010
    :cond_10
    if-eqz v4, :cond_12

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_12

    .line 1011
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->extractMnoFromImpi(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1012
    .local v7, "operatorFromImpi":Ljava/lang/String;
    move-object v11, v5

    .line 1013
    .local v11, "imsiFromImpi":Ljava/lang/String;
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_11

    .line 1014
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->extractImsiFromImpi(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1016
    :cond_11
    sget-object v27, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    move-object/from16 v28, v7

    move-object/from16 v29, v11

    move-object/from16 v30, v6

    move-object/from16 v31, v10

    move-object/from16 v32, v9

    invoke-virtual/range {v27 .. v32}, Lcom/sec/internal/ims/imsservice/MnoMap;->getMnoName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v13

    .line 1017
    .local v13, "simMno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v13}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v14

    if-eqz v14, :cond_12

    .line 1018
    move-object v3, v7

    iput-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mOperatorFromImpi:Ljava/lang/String;

    .line 1019
    move-object v5, v11

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mImsiFromImpi:Ljava/lang/String;

    .line 1023
    .end local v7    # "operatorFromImpi":Ljava/lang/String;
    .end local v11    # "imsiFromImpi":Ljava/lang/String;
    .end local v13    # "simMno":Lcom/sec/internal/ims/util/Mno;
    :cond_12
    sget-object v27, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    move-object/from16 v28, v3

    move-object/from16 v29, v5

    move-object/from16 v30, v6

    move-object/from16 v31, v10

    move-object/from16 v32, v9

    invoke-virtual/range {v27 .. v32}, Lcom/sec/internal/ims/imsservice/MnoMap;->getMnoName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1024
    .local v7, "mnoname":Ljava/lang/String;
    sget-object v11, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    invoke-virtual {v11, v3}, Lcom/sec/internal/ims/imsservice/MnoMap;->isGcBlockListContains(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_13

    invoke-direct {v0, v7}, Lcom/sec/internal/ims/imsservice/SimManager;->isMnoHasGcBlockExtension(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_13

    const/4 v11, 0x1

    goto :goto_5

    :cond_13
    const/4 v11, 0x0

    :goto_5
    move v2, v11

    .line 1025
    iget v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "isGlobalGcEnabled: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v8, v11, v13}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1026
    sget-object v11, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 1027
    const/4 v2, 0x0

    .line 1029
    :cond_14
    invoke-direct {v0, v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getMnoNameWithoutGcExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 1030
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    const-string v13, "LABSIM"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_15

    .line 1031
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1032
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 1033
    const/4 v11, 0x1

    iput-boolean v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mLabSimCard:Z

    .line 1034
    const/4 v2, 0x0

    goto :goto_6

    .line 1036
    :cond_15
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-static {v11}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v11

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1037
    const/4 v11, 0x0

    iput-boolean v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mLabSimCard:Z

    .line 1042
    :goto_6
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    const-string v13, "SUP"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_16

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-ne v11, v13, :cond_16

    .line 1043
    iget v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v13, "With SUP CSC, use GCF profile for GTS testing."

    invoke-static {v8, v11, v13}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1044
    sget-object v11, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1045
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 1048
    :cond_16
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-ne v11, v13, :cond_17

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    const-string v13, "DEFAULT"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_17

    .line 1049
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v14, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "] onSimStateChanged, Update Country, Region"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1051
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-static {v11}, Lcom/sec/internal/ims/util/Mno;->getCountryFromMnomap(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno$Country;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/internal/ims/util/Mno;->updateCountryGenerictMno(Lcom/sec/internal/ims/util/Mno$Country;)V

    .line 1052
    sget-object v11, Lcom/sec/internal/ims/util/Mno;->GENERIC:Lcom/sec/internal/ims/util/Mno;

    iput-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1056
    .end local v7    # "mnoname":Ljava/lang/String;
    :cond_17
    :goto_7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v11, v34

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v13, "|LOADED"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1058
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "] SIM PLMN: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ", mSimMno: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1059
    invoke-virtual {v12}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ")"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1058
    invoke-virtual {v7, v11}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1062
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimDataAdaptor()Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    move-result-object v7

    iput-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    .line 1065
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v7}, Landroid/content/ContentValues;->clear()V

    .line 1066
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    move-object/from16 v14, v33

    invoke-virtual {v7, v14, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1067
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    const-string v12, "globalgcenabled"

    invoke-virtual {v7, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1068
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v15, v22

    invoke-virtual {v7, v15, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1069
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/imsservice/SimManager;->getMvnoName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v12, v21

    invoke-virtual {v7, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1070
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v11, "imsi"

    invoke-virtual {v7, v11, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1073
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->updateCommonHeader(Ljava/lang/String;)V

    .line 1075
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-eq v7, v11, :cond_18

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->SAMSUNG:Lcom/sec/internal/ims/util/Mno;

    if-eq v7, v11, :cond_18

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    .line 1076
    const-string v11, "GCF"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_18

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    const-string v11, "SUP"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_18

    const/4 v7, 0x1

    goto :goto_8

    :cond_18
    const/4 v7, 0x0

    .line 1078
    .local v7, "useCscImsSetting":Z
    :goto_8
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->checkOutBoundSIM()Z

    move-result v11

    iput-boolean v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsOutBoundSIM:Z

    .line 1080
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    iget v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 1081
    invoke-static {v11, v12, v13}, Lcom/sec/internal/ims/settings/ImsProfileLoaderInternal;->getProfileListWithMnoName(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v11

    .line 1082
    .local v11, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    const/4 v12, 0x0

    .line 1083
    .local v12, "isSimMobility":Z
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_9
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/ims/settings/ImsProfile;

    .line 1084
    .local v14, "p":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v14}, Lcom/sec/ims/settings/ImsProfile;->getSimMobility()Z

    move-result v17

    if-eqz v17, :cond_19

    .line 1085
    const/4 v12, 0x1

    .line 1086
    goto :goto_a

    .line 1088
    .end local v14    # "p":Lcom/sec/ims/settings/ImsProfile;
    :cond_19
    goto :goto_9

    .line 1090
    :cond_1a
    :goto_a
    if-eqz v12, :cond_1c

    .line 1091
    iget v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v14, "isSimMobility true"

    invoke-static {v8, v13, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1092
    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v14, 0x3

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-object/from16 v17, v1

    move-object/from16 v1, v20

    .end local v1    # "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    .local v17, "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    invoke-virtual {v13, v1, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1093
    invoke-static {}, Lcom/sec/internal/ims/util/CscParser;->getSimMobilityImsSettings()Landroid/content/ContentValues;

    move-result-object v13

    .line 1094
    .local v13, "cscImsSettings":Landroid/content/ContentValues;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v14, v13}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1096
    invoke-direct {v0, v11}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMobilityRcsSettings(Ljava/util/List;)Landroid/content/ContentValues;

    move-result-object v14

    .line 1097
    .local v14, "rcsSettings":Landroid/content/ContentValues;
    move-object/from16 v20, v3

    .end local v3    # "operator":Ljava/lang/String;
    .local v20, "operator":Ljava/lang/String;
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v3, v14}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1099
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 1100
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    move-object/from16 v21, v4

    .end local v4    # "impi":Ljava/lang/String;
    .local v21, "impi":Ljava/lang/String;
    const-string v4, "Voice_Domain_Preference_EUTRAN"

    move-object/from16 v22, v5

    .end local v5    # "imsi":Ljava/lang/String;
    .local v22, "imsi":Ljava/lang/String;
    const-string v5, "IMSPSVoicePreferred"

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    .line 1099
    .end local v21    # "impi":Ljava/lang/String;
    .end local v22    # "imsi":Ljava/lang/String;
    .restart local v4    # "impi":Ljava/lang/String;
    .restart local v5    # "imsi":Ljava/lang/String;
    :cond_1b
    move-object/from16 v21, v4

    move-object/from16 v22, v5

    .line 1103
    .end local v4    # "impi":Ljava/lang/String;
    .end local v5    # "imsi":Ljava/lang/String;
    .end local v13    # "cscImsSettings":Landroid/content/ContentValues;
    .end local v14    # "rcsSettings":Landroid/content/ContentValues;
    .restart local v21    # "impi":Ljava/lang/String;
    .restart local v22    # "imsi":Ljava/lang/String;
    :goto_b
    move-object/from16 v27, v6

    move/from16 v23, v7

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    goto/16 :goto_10

    .end local v17    # "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    .end local v20    # "operator":Ljava/lang/String;
    .end local v21    # "impi":Ljava/lang/String;
    .end local v22    # "imsi":Ljava/lang/String;
    .restart local v1    # "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    .restart local v3    # "operator":Ljava/lang/String;
    .restart local v4    # "impi":Ljava/lang/String;
    .restart local v5    # "imsi":Ljava/lang/String;
    :cond_1c
    move-object/from16 v17, v1

    move-object/from16 v21, v4

    move-object/from16 v22, v5

    move-object/from16 v1, v20

    move-object/from16 v20, v3

    .end local v1    # "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    .end local v3    # "operator":Ljava/lang/String;
    .end local v4    # "impi":Ljava/lang/String;
    .end local v5    # "imsi":Ljava/lang/String;
    .restart local v17    # "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    .restart local v20    # "operator":Ljava/lang/String;
    .restart local v21    # "impi":Ljava/lang/String;
    .restart local v22    # "imsi":Ljava/lang/String;
    iget v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v3}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "XAS"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 1108
    iget v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v4, "for XAS use internal IMSSetting"

    invoke-static {v8, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1109
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1110
    invoke-static {}, Lcom/sec/internal/ims/util/CscParser;->getXasImsSetting()Landroid/content/ContentValues;

    move-result-object v3

    .line 1111
    .local v3, "XasSetting":Landroid/content/ContentValues;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v4, v3}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1112
    .end local v3    # "XasSetting":Landroid/content/ContentValues;
    move-object/from16 v27, v6

    move/from16 v23, v7

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    goto/16 :goto_10

    :cond_1d
    if-eqz v7, :cond_26

    iget-boolean v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mLabSimCard:Z

    if-nez v3, :cond_26

    .line 1113
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v3

    .line 1114
    .local v3, "cscImsSettings":Landroid/content/ContentValues;
    if-eqz v3, :cond_24

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_1e

    move-object/from16 v27, v6

    move/from16 v23, v7

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    goto/16 :goto_e

    .line 1121
    :cond_1e
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v4

    if-nez v4, :cond_20

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v4

    if-eqz v4, :cond_1f

    goto :goto_c

    :cond_1f
    move-object/from16 v27, v6

    move/from16 v23, v7

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    goto/16 :goto_d

    .line 1122
    :cond_20
    :goto_c
    const-string v4, "EnableIMS"

    .line 1124
    .local v4, "enableIMS":Ljava/lang/String;
    const-string v5, "EnableVoLTE"

    .line 1125
    .local v5, "enableVoLTE":Ljava/lang/String;
    const-string v13, "EnableVoiceoverWIFI"

    .line 1127
    .local v13, "enableVoWIFI":Ljava/lang/String;
    const-string v14, "EnableRCS"

    .line 1129
    .local v14, "enableRCS":Ljava/lang/String;
    nop

    .line 1130
    move-object/from16 v27, v6

    move/from16 v23, v7

    const/4 v6, 0x0

    .end local v6    # "gid1":Ljava/lang/String;
    .end local v7    # "useCscImsSetting":Z
    .local v23, "useCscImsSetting":Z
    .local v27, "gid1":Ljava/lang/String;
    invoke-static {v3, v4, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v7

    .line 1131
    .local v7, "isEnableIMS":Z
    nop

    .line 1132
    move-object/from16 v24, v4

    .end local v4    # "enableIMS":Ljava/lang/String;
    .local v24, "enableIMS":Ljava/lang/String;
    invoke-static {v3, v5, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v4

    .line 1133
    .local v4, "isEnableVoLTE":Z
    nop

    .line 1134
    move-object/from16 v26, v5

    .end local v5    # "enableVoLTE":Ljava/lang/String;
    .local v26, "enableVoLTE":Ljava/lang/String;
    invoke-static {v3, v13, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v5

    .line 1135
    .local v5, "isEnableVoWIFI":Z
    nop

    .line 1136
    move-object/from16 v28, v9

    .end local v9    # "spname":Ljava/lang/String;
    .local v28, "spname":Ljava/lang/String;
    invoke-static {v3, v14, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v9

    .line 1138
    .local v9, "isEnableRCS":Z
    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    move-object/from16 v29, v10

    .end local v10    # "gid2":Ljava/lang/String;
    .local v29, "gid2":Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v30, v11

    .end local v11    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    .local v30, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    const-string v11, "CscImsSettings,  isEnableIMS: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ", isEnableRCS: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ", isEnableVoLTE: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v11, ", isEnableVoWIFI: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v6, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1144
    if-eqz v7, :cond_21

    if-nez v4, :cond_23

    if-nez v5, :cond_23

    .line 1145
    :cond_21
    if-eqz v7, :cond_22

    if-eqz v9, :cond_22

    .line 1146
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v6, v3}, Lcom/sec/internal/ims/util/CscParser;->getDisableVoLTEImsSetting(Lcom/sec/internal/ims/util/Mno;Landroid/content/ContentValues;)V

    .line 1147
    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v10, "no cscimssettings for VoLTE,but Enable RCS. so update them as default ims setting values"

    invoke-static {v8, v6, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_d

    .line 1150
    :cond_22
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v6}, Lcom/sec/internal/ims/util/CscParser;->getDefaultImsSetting(Lcom/sec/internal/ims/util/Mno;)Landroid/content/ContentValues;

    move-result-object v3

    .line 1151
    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v10, "no cscimssettings for VoLTE, so update them as default ims setting values"

    invoke-static {v8, v6, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1157
    .end local v4    # "isEnableVoLTE":Z
    .end local v5    # "isEnableVoWIFI":Z
    .end local v7    # "isEnableIMS":Z
    .end local v9    # "isEnableRCS":Z
    .end local v13    # "enableVoWIFI":Ljava/lang/String;
    .end local v14    # "enableRCS":Ljava/lang/String;
    .end local v24    # "enableIMS":Ljava/lang/String;
    .end local v26    # "enableVoLTE":Ljava/lang/String;
    :cond_23
    :goto_d
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v1, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_f

    .line 1114
    .end local v23    # "useCscImsSetting":Z
    .end local v27    # "gid1":Ljava/lang/String;
    .end local v28    # "spname":Ljava/lang/String;
    .end local v29    # "gid2":Ljava/lang/String;
    .end local v30    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    .restart local v6    # "gid1":Ljava/lang/String;
    .local v7, "useCscImsSetting":Z
    .local v9, "spname":Ljava/lang/String;
    .restart local v10    # "gid2":Ljava/lang/String;
    .restart local v11    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_24
    move-object/from16 v27, v6

    move/from16 v23, v7

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    .line 1115
    .end local v6    # "gid1":Ljava/lang/String;
    .end local v7    # "useCscImsSetting":Z
    .end local v9    # "spname":Ljava/lang/String;
    .end local v10    # "gid2":Ljava/lang/String;
    .end local v11    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    .restart local v23    # "useCscImsSetting":Z
    .restart local v27    # "gid1":Ljava/lang/String;
    .restart local v28    # "spname":Ljava/lang/String;
    .restart local v29    # "gid2":Ljava/lang/String;
    .restart local v30    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :goto_e
    const v4, 0x10000004

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",DEFAULT:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1116
    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1115
    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1117
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v6, "cscImsSettings is null or Mno is DEFAULT"

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1118
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1119
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    invoke-static {v4}, Lcom/sec/internal/ims/util/CscParser;->getDefaultImsSetting(Lcom/sec/internal/ims/util/Mno;)Landroid/content/ContentValues;

    move-result-object v3

    .line 1159
    :goto_f
    if-eqz v3, :cond_25

    .line 1160
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v4, v3}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1162
    .end local v3    # "cscImsSettings":Landroid/content/ContentValues;
    :cond_25
    goto :goto_10

    .line 1112
    .end local v23    # "useCscImsSetting":Z
    .end local v27    # "gid1":Ljava/lang/String;
    .end local v28    # "spname":Ljava/lang/String;
    .end local v29    # "gid2":Ljava/lang/String;
    .end local v30    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    .restart local v6    # "gid1":Ljava/lang/String;
    .restart local v7    # "useCscImsSetting":Z
    .restart local v9    # "spname":Ljava/lang/String;
    .restart local v10    # "gid2":Ljava/lang/String;
    .restart local v11    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_26
    move-object/from16 v27, v6

    move/from16 v23, v7

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v30, v11

    .line 1163
    .end local v6    # "gid1":Ljava/lang/String;
    .end local v7    # "useCscImsSetting":Z
    .end local v9    # "spname":Ljava/lang/String;
    .end local v10    # "gid2":Ljava/lang/String;
    .end local v11    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    .restart local v23    # "useCscImsSetting":Z
    .restart local v27    # "gid1":Ljava/lang/String;
    .restart local v28    # "spname":Ljava/lang/String;
    .restart local v29    # "gid2":Ljava/lang/String;
    .restart local v30    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1166
    :goto_10
    if-eqz v2, :cond_27

    .line 1167
    iget v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v4, "for GC use internal IMSSetting"

    invoke-static {v8, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1168
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1169
    invoke-static {}, Lcom/sec/internal/ims/util/CscParser;->getGcImsSetting()Landroid/content/ContentValues;

    move-result-object v1

    .line 1170
    .local v1, "gcSetting":Landroid/content/ContentValues;
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v3, v1}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1172
    .end local v1    # "gcSetting":Landroid/content/ContentValues;
    :cond_27
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget v3, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 1173
    const-string v4, ""

    invoke-static {v1, v3, v15, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1175
    .end local v16    # "lastMno":Ljava/lang/String;
    .local v1, "lastMno":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateMno()V

    .line 1176
    .end local v2    # "isGlobalGcEnabled":Z
    .end local v12    # "isSimMobility":Z
    .end local v17    # "cscFeature":Lcom/sec/internal/ims/util/os/ImsCscFeature;
    .end local v21    # "impi":Ljava/lang/String;
    .end local v23    # "useCscImsSetting":Z
    .end local v25    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .end local v27    # "gid1":Ljava/lang/String;
    .end local v28    # "spname":Ljava/lang/String;
    .end local v29    # "gid2":Ljava/lang/String;
    .end local v30    # "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    move-object/from16 v6, p1

    move-object v2, v1

    move-object/from16 v3, v20

    move-object/from16 v1, v22

    goto/16 :goto_18

    .line 952
    .end local v1    # "lastMno":Ljava/lang/String;
    .end local v20    # "operator":Ljava/lang/String;
    .end local v22    # "imsi":Ljava/lang/String;
    .local v3, "operator":Ljava/lang/String;
    .local v4, "impi":Ljava/lang/String;
    .local v5, "imsi":Ljava/lang/String;
    .restart local v6    # "gid1":Ljava/lang/String;
    .restart local v9    # "spname":Ljava/lang/String;
    .restart local v10    # "gid2":Ljava/lang/String;
    .restart local v16    # "lastMno":Ljava/lang/String;
    .restart local v25    # "subInfo":Landroid/telephony/SubscriptionInfo;
    :cond_28
    move-object/from16 v21, v4

    move-object/from16 v27, v6

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    move-object/from16 v8, v35

    .line 953
    .end local v4    # "impi":Ljava/lang/String;
    .end local v6    # "gid1":Ljava/lang/String;
    .end local v9    # "spname":Ljava/lang/String;
    .end local v10    # "gid2":Ljava/lang/String;
    .restart local v21    # "impi":Ljava/lang/String;
    .restart local v27    # "gid1":Ljava/lang/String;
    .restart local v28    # "spname":Ljava/lang/String;
    .restart local v29    # "gid2":Ljava/lang/String;
    :goto_11
    iget v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string/jumbo v2, "onSimStateChange: [LOADED] but imsi is invalid. retry in 1 sec."

    invoke-static {v8, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 955
    const v1, 0x10000003

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",INVLD IMSI,"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 956
    invoke-static {v5}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 955
    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 957
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 958
    move-object/from16 v4, v26

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v6, 0x3e8

    invoke-virtual {v0, v1, v6, v7}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 960
    return-void

    .line 918
    .end local v5    # "imsi":Ljava/lang/String;
    .end local v21    # "impi":Ljava/lang/String;
    .end local v25    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .end local v27    # "gid1":Ljava/lang/String;
    .end local v28    # "spname":Ljava/lang/String;
    .end local v29    # "gid2":Ljava/lang/String;
    .end local v36    # "omcVer":D
    .local v7, "omcVer":D
    .local v17, "imsi":Ljava/lang/String;
    :cond_29
    move-wide/from16 v36, v7

    move-object v4, v10

    move-object v8, v11

    .line 919
    .end local v7    # "omcVer":D
    .restart local v36    # "omcVer":D
    :goto_12
    iget v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string/jumbo v2, "onSimStateChange: [LOADED] but operator is invalid. retry in 1 sec."

    invoke-static {v8, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 921
    const v1, 0x10000001

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",INVLD OP:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 922
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 923
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v4, 0x3e8

    invoke-virtual {v0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 925
    return-void

    .line 917
    .end local v18    # "changed":Z
    .end local v36    # "omcVer":D
    .local v5, "changed":Z
    .restart local v7    # "omcVer":D
    :cond_2a
    move/from16 v18, v5

    move-wide/from16 v36, v7

    move-object v8, v11

    .end local v5    # "changed":Z
    .end local v7    # "omcVer":D
    .restart local v18    # "changed":Z
    .restart local v36    # "omcVer":D
    move-object/from16 v6, p1

    move-object/from16 v2, v16

    move-object/from16 v1, v17

    goto/16 :goto_18

    .line 1177
    .end local v36    # "omcVer":D
    .restart local v7    # "omcVer":D
    :cond_2b
    move-wide/from16 v36, v7

    move-object v8, v11

    move-object v11, v14

    move-object v7, v15

    move-object v14, v4

    move-object v15, v6

    move-object v4, v10

    move-object v6, v1

    move-object/from16 v1, v20

    .end local v7    # "omcVer":D
    .restart local v36    # "omcVer":D
    const-string v9, "ISIM_LOADED"

    move-object v10, v6

    move-object/from16 v6, p1

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2f

    .line 1178
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] ISIM_LOADED"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1179
    iget-boolean v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    if-nez v1, :cond_2c

    .line 1180
    const/4 v5, 0x1

    move/from16 v18, v5

    .line 1182
    :cond_2c
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->INVALID_ISIM:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v1, v2, :cond_2d

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v1, v2, :cond_2d

    .line 1183
    const/16 v18, 0x1

    .line 1184
    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    .line 1186
    :cond_2d
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v1, v2, :cond_2e

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2e

    .line 1188
    const-string v1, "fix for exceptional case : LOADED notified before ISIM_LOADED"

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1189
    const/4 v1, 0x1

    move v5, v1

    .end local v18    # "changed":Z
    .local v1, "changed":Z
    goto :goto_13

    .line 1191
    .end local v1    # "changed":Z
    .restart local v18    # "changed":Z
    :cond_2e
    move/from16 v5, v18

    .end local v18    # "changed":Z
    .restart local v5    # "changed":Z
    :goto_13
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    move/from16 v18, v5

    move-object/from16 v2, v16

    move-object/from16 v1, v17

    goto/16 :goto_18

    .line 1192
    .end local v5    # "changed":Z
    .restart local v18    # "changed":Z
    :cond_2f
    const-string v9, "DELAYED_ISIM_LOAD"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_30

    .line 1193
    iget-boolean v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    if-nez v1, :cond_44

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v1, v2, :cond_44

    .line 1194
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] ISIM_LOADED"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1195
    const/4 v5, 0x1

    .line 1196
    .end local v18    # "changed":Z
    .restart local v5    # "changed":Z
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    move/from16 v18, v5

    move-object/from16 v2, v16

    move-object/from16 v1, v17

    goto/16 :goto_18

    .line 1198
    .end local v5    # "changed":Z
    .restart local v18    # "changed":Z
    :cond_30
    const-string v9, "NOT_READY"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_40

    .line 1199
    const-string v9, "UNKNOWN"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_31

    goto/16 :goto_17

    .line 1238
    :cond_31
    const-string v9, "ABSENT"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3d

    .line 1239
    sget-object v8, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->ABSENT:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {v0, v8}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    move-result v8

    .line 1241
    .end local v18    # "changed":Z
    .local v8, "changed":Z
    iget v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    move-object/from16 v26, v4

    const-string v4, "DRPT"

    invoke-static {v9, v6, v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->requestToSendStoredLog(ILandroid/content/Context;Ljava/lang/String;)V

    .line 1243
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v6, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v4, v6, :cond_3c

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v6, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOCKED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v4, v6, :cond_32

    goto/16 :goto_16

    .line 1264
    :cond_32
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "] SIM ABSENT"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1265
    const/4 v4, 0x0

    iput-boolean v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    .line 1266
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimDataAdaptor()Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    move-result-object v4

    iput-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    .line 1267
    if-eqz v8, :cond_33

    .line 1268
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReady(Ljava/lang/String;)V

    .line 1272
    :cond_33
    invoke-static {v2, v10}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    .line 1273
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 1274
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 1276
    :cond_34
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "] OMC_CODE(absent): "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 1278
    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1276
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1280
    const-wide/high16 v9, 0x4014000000000000L    # 5.0

    cmpl-double v2, v36, v9

    if-ltz v2, :cond_36

    .line 1281
    iget v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    if-nez v2, :cond_35

    .line 1282
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v7, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    goto :goto_14

    .line 1284
    :cond_35
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    const-string/jumbo v4, "ro.csc.omcnw_code2"

    invoke-static {v4, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    goto :goto_14

    .line 1287
    :cond_36
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v7, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    .line 1290
    :goto_14
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    .line 1291
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "] OMCNW_CODE(absent): "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", mNetMno: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    .line 1293
    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1291
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1294
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1295
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 1297
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v6, "|ABSENT"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1300
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v2}, Landroid/content/ContentValues;->clear()V

    .line 1301
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v2, v14, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1302
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v15, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1303
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getMvnoName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1304
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1306
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_39

    .line 1307
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    .line 1309
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v1

    .line 1308
    invoke-static {v1}, Lcom/sec/ims/extensions/Extensions$SubscriptionManager;->getDefaultDataPhoneId(Landroid/telephony/SubscriptionManager;)I

    move-result v1

    .line 1310
    .local v1, "defaultPhoneId":I
    if-eqz v19, :cond_37

    if-eqz v19, :cond_38

    iget v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    if-ne v1, v2, :cond_38

    .line 1311
    :cond_37
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateMno()V

    .line 1313
    .end local v1    # "defaultPhoneId":I
    :cond_38
    goto :goto_15

    :cond_39
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DSDS_SI_DDS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 1314
    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3b

    .line 1315
    :cond_3a
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateMno()V

    .line 1318
    :cond_3b
    :goto_15
    return-void

    .line 1245
    :cond_3c
    :goto_16
    move-object/from16 v4, v26

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->removeMessages(ILjava/lang/Object;)V

    .line 1248
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "] SIM REMOVED"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1249
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->onSimRemoved()V

    .line 1251
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v2, v15}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1253
    .local v2, "lastMnoName":Ljava/lang/String;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v4}, Landroid/content/ContentValues;->clear()V

    .line 1254
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v4, v14, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1255
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v4, v15, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1256
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v4, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1257
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1258
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateMno()V

    .line 1261
    return-void

    .line 1319
    .end local v2    # "lastMnoName":Ljava/lang/String;
    .end local v8    # "changed":Z
    .restart local v18    # "changed":Z
    :cond_3d
    const-string v4, "LOCKED"

    move-object/from16 v6, p1

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_44

    .line 1320
    sget-object v4, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOCKED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    move-result v4

    .line 1323
    .end local v18    # "changed":Z
    .local v4, "changed":Z
    invoke-static {v2, v10}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    .line 1324
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3e

    .line 1325
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 1327
    :cond_3e
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "] SIM LOCKED"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1328
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "] OMC_CODE(locked): "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 1330
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1328
    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1332
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1333
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 1335
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-static {v2, v7}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1338
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v2}, Landroid/content/ContentValues;->clear()V

    .line 1339
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v2, v14, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1340
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v15, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1341
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getMvnoName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1342
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v1, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1344
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateMno()V

    .line 1345
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    const/4 v2, 0x2

    new-array v2, v2, [Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v7, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    aput-object v7, v2, v5

    sget-object v5, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->ABSENT:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    const/4 v7, 0x1

    aput-object v5, v2, v7

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->isOneOf([Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    move-result v1

    if-nez v1, :cond_3f

    if-eqz v4, :cond_3f

    .line 1348
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReady(Ljava/lang/String;)V

    .line 1350
    :cond_3f
    return-void

    .line 1200
    .end local v4    # "changed":Z
    .restart local v18    # "changed":Z
    :cond_40
    :goto_17
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v9, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v7, v9, :cond_41

    .line 1202
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->removeMessages(ILjava/lang/Object;)V

    .line 1203
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->onSimNotReady()V

    .line 1204
    return-void

    .line 1208
    :cond_41
    invoke-static {v2, v10}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    .line 1209
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    .line 1210
    .local v2, "salesCodeMno":Lcom/sec/internal/ims/util/Mno;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_42

    .line 1211
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/util/Mno;->fromSalesCode(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 1214
    :cond_42
    const-string v4, "UNKNOWN"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_43

    .line 1215
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/imsservice/SimManager;->needImsUpUknownState(Lcom/sec/internal/ims/util/Mno;)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_43

    .line 1216
    iput-object v2, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 1217
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "] SIM UNKNOWN"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1218
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "] OMC_CODE(unknown): "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->OMC_CODE:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    .line 1220
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1218
    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1222
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    iput-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    .line 1223
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 1225
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-static {v4, v7}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 1228
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    invoke-virtual {v4}, Landroid/content/ContentValues;->clear()V

    .line 1229
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v4, v14, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1230
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v15, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1231
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getMvnoName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1232
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1234
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->updateMno()V

    .line 1235
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReady(Ljava/lang/String;)V

    .line 1236
    return-void

    .line 1238
    .end local v2    # "salesCodeMno":Lcom/sec/internal/ims/util/Mno;
    :cond_43
    nop

    .line 1353
    :cond_44
    move-object/from16 v2, v16

    move-object/from16 v1, v17

    .end local v16    # "lastMno":Ljava/lang/String;
    .end local v17    # "imsi":Ljava/lang/String;
    .local v1, "imsi":Ljava/lang/String;
    .local v2, "lastMno":Ljava/lang/String;
    :goto_18
    if-eqz v18, :cond_4d

    .line 1354
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v4

    if-eqz v4, :cond_4b

    .line 1355
    iget v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v5, "handleSimChange: SIM is ready."

    invoke-static {v8, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1357
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v4

    if-eqz v4, :cond_45

    .line 1358
    iput-object v1, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mLastImsi:Ljava/lang/String;

    goto :goto_19

    .line 1360
    :cond_45
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v5

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mLastImsi:Ljava/lang/String;

    .line 1364
    :goto_19
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 1365
    .local v4, "cvSIMI":Landroid/content/ContentValues;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    iget-boolean v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsRefresh:Z

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    .line 1366
    invoke-static {v9, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v9

    .line 1365
    invoke-static {v5, v7, v9}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getEventType(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;ZZ)I

    move-result v5

    .line 1367
    .local v5, "eventType":I
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v9

    invoke-interface {v7, v9}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getGroupIdLevel1(I)Ljava/lang/String;

    move-result-object v7

    .line 1369
    .local v7, "gid1":Ljava/lang/String;
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "EVTT"

    invoke-virtual {v4, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1370
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v9

    const/4 v10, 0x0

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "SCID"

    invoke-virtual {v4, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1371
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_46

    .line 1372
    const/16 v9, 0x10

    .line 1373
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {v7, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 1372
    const-string v10, "GID1"

    invoke-virtual {v4, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1375
    :cond_46
    iget-boolean v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "ISIM"

    invoke-virtual {v4, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1376
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    sget-object v10, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 1378
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v10

    iget v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 1377
    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 1376
    const-string v10, "VLTS"

    invoke-virtual {v4, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1379
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    sget-object v10, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 1381
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v10

    iget v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 1380
    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 1379
    const-string v10, "VILS"

    invoke-virtual {v4, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1383
    const/4 v9, 0x1

    .line 1384
    .local v9, "validForNotify":Z
    const/4 v10, 0x0

    .line 1388
    .local v10, "simValidity":I
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v11, v12, :cond_47

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isGBASupported()Z

    move-result v11

    if-nez v11, :cond_47

    .line 1389
    sget-object v11, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->GBA_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->getValue()I

    move-result v11

    or-int/2addr v10, v11

    .line 1393
    :cond_47
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    if-eqz v11, :cond_48

    invoke-interface {v11}, Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;->hasValidMsisdn()Z

    move-result v11

    if-nez v11, :cond_48

    .line 1394
    sget-object v11, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->MSISDN_INVALID:Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/SimManager$SIM_VALIDITY;->getValue()I

    move-result v11

    or-int/2addr v10, v11

    .line 1395
    const/4 v9, 0x0

    .line 1398
    :cond_48
    if-lez v10, :cond_49

    .line 1399
    invoke-static {v10}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->intToHexStr(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "SMVL"

    invoke-virtual {v4, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1403
    :cond_49
    iget-boolean v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    if-eqz v11, :cond_4a

    .line 1404
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getISimDataValidity()I

    move-result v11

    .line 1405
    .local v11, "isimValidity":I
    if-lez v11, :cond_4a

    .line 1406
    nop

    .line 1407
    invoke-static {v11}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->intToHexStr(I)Ljava/lang/String;

    move-result-object v12

    .line 1406
    const-string v13, "ISVL"

    invoke-virtual {v4, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1409
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 1410
    const-string v14, "block_regi_on_invalid_isim"

    const/4 v15, 0x1

    invoke-static {v12, v13, v14, v15}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_4a

    .line 1411
    iget v12, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string/jumbo v13, "onSimStateChange: invalid ISIM!"

    invoke-static {v8, v12, v13}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1412
    sget-object v8, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->INVALID_ISIM:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-direct {v0, v8}, Lcom/sec/internal/ims/imsservice/SimManager;->updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z

    .line 1413
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "slot["

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "] INVALID_FIELD"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1414
    const v8, 0x10000005

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget v13, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ",INVLD ISIM,"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v8, v12}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1420
    .end local v11    # "isimValidity":I
    :cond_4a
    iget v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    const-string v12, "SIMI"

    invoke-static {v8, v11, v12, v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 1423
    const/4 v8, 0x0

    iput-boolean v8, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsRefresh:Z

    .line 1425
    if-eqz v9, :cond_4d

    .line 1426
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReady(Ljava/lang/String;)V

    goto :goto_1a

    .line 1428
    .end local v4    # "cvSIMI":Landroid/content/ContentValues;
    .end local v5    # "eventType":I
    .end local v7    # "gid1":Ljava/lang/String;
    .end local v9    # "validForNotify":Z
    .end local v10    # "simValidity":I
    :cond_4b
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v5, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v4, v5, :cond_4d

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isISimAppLoaded()Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 1430
    iget-boolean v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsCrashSimEvent:Z

    if-eqz v4, :cond_4c

    .line 1431
    const/4 v4, 0x0

    iput-boolean v4, v0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsCrashSimEvent:Z

    .line 1432
    const-string v4, "ISIM_LOADED"

    const/4 v5, 0x1

    invoke-virtual {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessage(Landroid/os/Message;)Z

    .line 1434
    return-void

    .line 1437
    :cond_4c
    const/4 v5, 0x1

    const-string v4, "DELAYED_ISIM_LOAD"

    invoke-virtual {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    const-wide/16 v7, 0x2710

    invoke-virtual {v0, v4, v7, v8}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    nop

    .line 1440
    :cond_4d
    :goto_1a
    return-void
.end method

.method private onSoftphoneAuthDone(Ljava/lang/String;)V
    .locals 3
    .param p1, "result"    # Ljava/lang/String;

    .line 806
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "aka result : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SimManager"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",LEN:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 808
    invoke-static {p1}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 807
    const v2, 0x10000031

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 809
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 810
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;->mResponse:Landroid/os/Message;

    if-eqz v0, :cond_1

    .line 811
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;->mResponse:Landroid/os/Message;

    new-instance v1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 812
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;->mResponse:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    .line 816
    :cond_0
    const-string v0, "aka failed"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->sendEmptyMessage(I)Z

    .line 819
    :cond_1
    :goto_0
    return-void
.end method

.method private onSoftphoneAuthFailed()V
    .locals 2

    .line 822
    const-string v0, "SimManager"

    const-string/jumbo v1, "onSoftphoneAuthFailed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;->mResponse:Landroid/os/Message;

    const/16 v1, 0x2e

    iput v1, v0, Landroid/os/Message;->what:I

    .line 824
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;->mResponse:Landroid/os/Message;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 825
    return-void
.end method

.method private readSimStateProperty()Ljava/lang/String;
    .locals 10

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    const-string v1, "UNKNOWN"

    if-nez v0, :cond_0

    .line 506
    return-object v1

    .line 509
    :cond_0
    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v3, "gsm.sim.state"

    invoke-interface {v0, v2, v3, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 511
    .local v0, "state":Ljava/lang/String;
    const/4 v2, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, -0x79d7dbfb

    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eq v3, v4, :cond_7

    if-eqz v3, :cond_6

    const v4, 0x4a3e183

    if-eq v3, v4, :cond_5

    const v4, 0x19d1382a

    if-eq v3, v4, :cond_4

    const v4, 0x3da260f7

    if-eq v3, v4, :cond_3

    const v4, 0x72b3d739

    if-eq v3, v4, :cond_2

    :cond_1
    goto :goto_0

    :cond_2
    const-string v3, "ABSENT"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_3
    const-string v3, "NOT_READY"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v8

    goto :goto_0

    :cond_4
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v5

    goto :goto_0

    :cond_5
    const-string v3, "READY"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v9

    goto :goto_0

    :cond_6
    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v6

    goto :goto_0

    :cond_7
    const-string v3, "LOADED"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v7

    :goto_0
    if-eqz v2, :cond_9

    if-eq v2, v9, :cond_9

    if-eq v2, v8, :cond_9

    if-eq v2, v7, :cond_9

    if-eq v2, v6, :cond_8

    if-eq v2, v5, :cond_8

    .line 522
    const-string v1, "LOCKED"

    return-object v1

    .line 519
    :cond_8
    return-object v1

    .line 516
    :cond_9
    return-object v0
.end method

.method private updateCommonHeader(Ljava/lang/String;)V
    .locals 4
    .param p1, "plmn"    # Ljava/lang/String;

    .line 2160
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 2161
    .local v0, "commonHeader":Landroid/content/ContentValues;
    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "SLOT"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2162
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->OMCNW_CODE:Ljava/lang/String;

    const-string v2, "OMNW"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2163
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    const-string v2, "MNON"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2164
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 2165
    const-string v2, "%-6s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x20

    const/16 v3, 0x23

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    .line 2164
    const-string v2, "PLMN"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2166
    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->setCommonHeader(ILandroid/content/ContentValues;)V

    .line 2167
    return-void
.end method

.method private updateMno()V
    .locals 6

    .line 1462
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string/jumbo v2, "updateMno:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1463
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "phoneId"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1466
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v2, "CscImsSettings"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 1467
    .local v0, "cscImsSettingType":Ljava/lang/Integer;
    if-nez v0, :cond_0

    .line 1468
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1473
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v3, "imsi"

    invoke-virtual {v2, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1474
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1477
    :cond_1
    const v2, 0x1000000d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1479
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_2

    .line 1480
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->mnoInfoSummary()V

    .line 1483
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager;->URI_UPDATE_MNO:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simslot"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 1484
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    .line 1485
    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v2

    .line 1486
    .local v2, "uri":Landroid/net/Uri;
    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "updateMno ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1487
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1488
    return-void
.end method

.method private updateSimState(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;)Z
    .locals 3
    .param p1, "state"    # Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 828
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    .line 829
    return v1

    .line 832
    :cond_0
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 833
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    .line 835
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v0, v2, :cond_1

    .line 836
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsOutBoundSIM:Z

    .line 839
    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public deRegisterSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/ISimEventListener;

    .line 1874
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mEventListeners:Ljava/util/List;

    monitor-enter v0

    .line 1875
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mEventListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1876
    monitor-exit v0

    .line 1877
    return-void

    .line 1876
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public deregisterForSimReady(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 383
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimReadyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 384
    return-void
.end method

.method public deregisterForSimRefresh(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 434
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRefreshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 435
    return-void
.end method

.method public deregisterForSimRemoved(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 449
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRemovedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 450
    return-void
.end method

.method public deregisterForSimStateChanged(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStateChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 462
    return-void
.end method

.method public dump()V
    .locals 5

    .line 2170
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dump of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SimManager"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2171
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2172
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "subID: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2173
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mSimStatePrev: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStatePrev:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2174
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mSimState: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2175
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mIsimLoaded: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2176
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mIsOutBound: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsOutBoundSIM:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2177
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    if-eqz v0, :cond_0

    .line 2178
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mSimDataAdaptor : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    .line 2179
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2178
    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2181
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-eqz v0, :cond_2

    .line 2182
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2183
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "impi: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpi(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2184
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "msisdn: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2185
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "homedomainName: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 2186
    invoke-interface {v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimDomain(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2185
    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2187
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "impuFromSim[]: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 2188
    invoke-interface {v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpu(I)[Ljava/lang/String;

    move-result-object v3

    .line 2187
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2190
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "operator: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 2191
    invoke-interface {v3, v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2190
    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;ILjava/lang/String;)V

    .line 2193
    :cond_2
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2196
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 2197
    return-void
.end method

.method public extractImsiFromImpi(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "impi"    # Ljava/lang/String;

    .line 2251
    const-string v0, "SimManager"

    if-nez p1, :cond_0

    .line 2252
    const-string v1, "IMPI is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2253
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2256
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2257
    const-string v1, "IMPI is empty"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2258
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2261
    :cond_1
    const-string v1, "@"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 2263
    .local v1, "end":I
    const/16 v2, 0xe

    if-lt v1, v2, :cond_2

    .line 2264
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 2265
    .local v0, "imsi":Ljava/lang/String;
    return-object v0

    .line 2267
    .end local v0    # "imsi":Ljava/lang/String;
    :cond_2
    const-string v2, "@ not found, IMPI is invalid"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2268
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public extractMnoFromImpi(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "impi"    # Ljava/lang/String;

    .line 2209
    const-string v0, "\\d+@ims\\.mnc\\d+\\.mcc\\d+\\.3gppnetwork\\.org"

    .line 2213
    .local v0, "impiPattern":Ljava/lang/String;
    const-string v1, "SimManager"

    if-nez p1, :cond_0

    .line 2214
    const-string v2, "IMPI is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2215
    const/4 v1, 0x0

    return-object v1

    .line 2218
    :cond_0
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 2219
    .local v2, "p":Ljava/util/regex/Pattern;
    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 2221
    .local v3, "m":Ljava/util/regex/Matcher;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2222
    const-string v4, "IMPI is empty"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2223
    const-string v1, ""

    return-object v1

    .line 2226
    :cond_1
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2228
    const-string v1, "mcc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x3

    .line 2229
    .local v1, "start":I
    const-string v4, "."

    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    .line 2230
    .local v5, "end":I
    invoke-virtual {p1, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 2232
    .local v6, "mccMnc":Ljava/lang/String;
    const-string v7, "mnc"

    invoke-virtual {p1, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    add-int/lit8 v7, v7, 0x3

    .line 2233
    .end local v1    # "start":I
    .local v7, "start":I
    invoke-virtual {p1, v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    .line 2234
    .end local v5    # "end":I
    .local v1, "end":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .end local v6    # "mccMnc":Ljava/lang/String;
    .local v4, "mccMnc":Ljava/lang/String;
    goto :goto_0

    .line 2236
    .end local v1    # "end":I
    .end local v4    # "mccMnc":Ljava/lang/String;
    .end local v7    # "start":I
    :cond_2
    const/4 v7, 0x0

    .line 2237
    .restart local v7    # "start":I
    const-string v1, "@"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 2238
    .restart local v1    # "end":I
    const/16 v4, 0xe

    if-ne v1, v4, :cond_3

    .line 2239
    const/4 v4, 0x5

    invoke-virtual {p1, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .restart local v4    # "mccMnc":Ljava/lang/String;
    goto :goto_0

    .line 2241
    .end local v4    # "mccMnc":Ljava/lang/String;
    :cond_3
    const/4 v4, 0x6

    invoke-virtual {p1, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 2244
    .restart local v4    # "mccMnc":Ljava/lang/String;
    :goto_0
    return-object v4
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 1860
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getDerivedImpi()Ljava/lang/String;
    .locals 9

    .line 1953
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string v2, "getDerivedImpi:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1954
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1955
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v2

    .line 1957
    .local v2, "imsi":Ljava/lang/String;
    const-string v3, "111@example.com"

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_1

    .line 1963
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v4

    .line 1965
    .local v4, "operator":Ljava/lang/String;
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidSimOperator(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1966
    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v5, "getDerivedImpi: operator is invalid"

    invoke-static {v1, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1967
    const/4 v1, 0x0

    return-object v1

    .line 1972
    :cond_1
    const/4 v5, 0x3

    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 1973
    .local v7, "mcc":I
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1978
    .local v1, "mnc":I
    nop

    .line 1981
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    const/4 v8, 0x1

    if-ne v0, v3, :cond_2

    .line 1982
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string v6, "%s@lte-lguplus.co.kr"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .local v3, "impi":Ljava/lang/String;
    goto :goto_0

    .line 1983
    .end local v3    # "impi":Ljava/lang/String;
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TWM:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_3

    .line 1984
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string v6, "%s@ims.taiwanmobile.com"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "impi":Ljava/lang/String;
    goto :goto_0

    .line 1985
    .end local v3    # "impi":Ljava/lang/String;
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_4

    .line 1986
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string v6, "%s@ims.mnc011.mcc460.3gppnetwork.org"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "impi":Ljava/lang/String;
    goto :goto_0

    .line 1987
    .end local v3    # "impi":Ljava/lang/String;
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_5

    .line 1988
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string v6, "%s@ims.mnc007.mcc455.3gppnetwork.org"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "impi":Ljava/lang/String;
    goto :goto_0

    .line 1990
    .end local v3    # "impi":Ljava/lang/String;
    :cond_5
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v2, v5, v6

    .line 1991
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v8

    const/4 v6, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v6

    .line 1990
    const-string v6, "%s@ims.mnc%03d.mcc%03d.3gppnetwork.org"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1993
    .restart local v3    # "impi":Ljava/lang/String;
    :goto_0
    return-object v3

    .line 1974
    .end local v1    # "mnc":I
    .end local v3    # "impi":Ljava/lang/String;
    .end local v7    # "mcc":I
    :catch_0
    move-exception v5

    .line 1975
    .local v5, "e":Ljava/lang/NumberFormatException;
    iget v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getDerivedImpi: operator is invalid. operator="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1977
    return-object v3

    .line 1958
    .end local v4    # "operator":Ljava/lang/String;
    .end local v5    # "e":Ljava/lang/NumberFormatException;
    :cond_6
    :goto_1
    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v5, "getDerivedImpi: IMSI is not found. Using [sip:111@example.com]"

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1960
    return-object v3
.end method

.method public getDerivedImpu()Ljava/lang/String;
    .locals 9

    .line 2000
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string v2, "getDerivedImpu:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2001
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 2002
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v2

    .line 2004
    .local v2, "imsi":Ljava/lang/String;
    const/4 v3, 0x0

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_1

    .line 2009
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v4

    .line 2011
    .local v4, "operator":Ljava/lang/String;
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidSimOperator(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 2012
    iget v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v6, "getDerivedImpu: operator is invalid"

    invoke-static {v1, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2013
    return-object v3

    .line 2018
    :cond_1
    const/4 v5, 0x3

    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 2019
    .local v7, "mcc":I
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2024
    .local v1, "mnc":I
    nop

    .line 2027
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TWM:Lcom/sec/internal/ims/util/Mno;

    const/4 v8, 0x1

    if-ne v0, v3, :cond_2

    .line 2028
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string/jumbo v6, "sip:%s@ims.taiwanmobile.com"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .local v3, "impu":Ljava/lang/String;
    goto :goto_0

    .line 2029
    .end local v3    # "impu":Ljava/lang/String;
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_3

    .line 2030
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string/jumbo v6, "sip:%s@ims.mnc011.mcc460.3gppnetwork.org"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "impu":Ljava/lang/String;
    goto :goto_0

    .line 2031
    .end local v3    # "impu":Ljava/lang/String;
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_4

    .line 2032
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v2, v5, v6

    const-string/jumbo v6, "sip:%s@ims.mnc007.mcc455.3gppnetwork.org"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "impu":Ljava/lang/String;
    goto :goto_0

    .line 2034
    .end local v3    # "impu":Ljava/lang/String;
    :cond_4
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v2, v5, v6

    .line 2035
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v8

    const/4 v6, 0x2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v6

    .line 2034
    const-string/jumbo v6, "sip:%s@ims.mnc%03d.mcc%03d.3gppnetwork.org"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 2037
    .restart local v3    # "impu":Ljava/lang/String;
    :goto_0
    return-object v3

    .line 2020
    .end local v1    # "mnc":I
    .end local v3    # "impu":Ljava/lang/String;
    .end local v7    # "mcc":I
    :catch_0
    move-exception v5

    .line 2021
    .local v5, "e":Ljava/lang/NumberFormatException;
    iget v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getDerivedImpu: operator is invalid. operator="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2023
    return-object v3

    .line 2005
    .end local v4    # "operator":Ljava/lang/String;
    .end local v5    # "e":Ljava/lang/NumberFormatException;
    :cond_5
    :goto_1
    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v5, "getDerivedImpu: IMSI is not found."

    invoke-static {v1, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2006
    return-object v3
.end method

.method public getDerivedImpuFromMsisdn()Ljava/lang/String;
    .locals 9

    .line 1907
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string v2, "getDerivedImpuFromMsisdn:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1908
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1910
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    .line 1912
    .local v2, "msisdn":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 1913
    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v5, "getDerivedImpuFromMsisdn: msisdn is not found"

    invoke-static {v1, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1914
    return-object v4

    .line 1917
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 1919
    .local v3, "operator":Ljava/lang/String;
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->isValidSimOperator(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1920
    iget v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v6, "getDerivedImpuFromMsisdn: operator is invalid"

    invoke-static {v1, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1921
    return-object v4

    .line 1926
    :cond_1
    const/4 v4, 0x3

    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 1927
    .local v6, "mcc":I
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1932
    .local v1, "mnc":I
    nop

    .line 1935
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    const/4 v8, 0x1

    if-ne v0, v7, :cond_2

    .line 1936
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v7, v8, [Ljava/lang/Object;

    aput-object v2, v7, v5

    const-string/jumbo v5, "sip:%s@ims.bell.ca"

    invoke-static {v4, v5, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .local v4, "impu":Ljava/lang/String;
    goto :goto_0

    .line 1937
    .end local v4    # "impu":Ljava/lang/String;
    :cond_2
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v7, :cond_4

    .line 1938
    if-eqz v2, :cond_3

    const-string v4, "+82"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1939
    const-string v7, "0"

    invoke-virtual {v2, v4, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 1941
    :cond_3
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v7, v8, [Ljava/lang/Object;

    aput-object v2, v7, v5

    const-string/jumbo v5, "sip:%s@lte-lguplus.co.kr"

    invoke-static {v4, v5, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .restart local v4    # "impu":Ljava/lang/String;
    goto :goto_0

    .line 1943
    .end local v4    # "impu":Ljava/lang/String;
    :cond_4
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v5

    .line 1944
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v8

    const/4 v5, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v4, v5

    .line 1943
    const-string/jumbo v5, "sip:%s@ims.mnc%03d.mcc%03d.3gppnetwork.org"

    invoke-static {v7, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1946
    .restart local v4    # "impu":Ljava/lang/String;
    :goto_0
    return-object v4

    .line 1928
    .end local v1    # "mnc":I
    .end local v4    # "impu":Ljava/lang/String;
    .end local v6    # "mcc":I
    :catch_0
    move-exception v4

    .line 1929
    .local v4, "e":Ljava/lang/NumberFormatException;
    iget v5, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDerivedImpi: operator is invalid. operator="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1931
    const-string v1, "111@example.com"

    return-object v1
.end method

.method public getDevMno()Lcom/sec/internal/ims/util/Mno;
    .locals 1

    .line 2114
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mDevMno:Lcom/sec/internal/ims/util/Mno;

    return-object v0
.end method

.method public getEfImpuList()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2041
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2043
    .local v0, "impus":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpu(I)[Ljava/lang/String;

    move-result-object v1

    .line 2044
    .local v1, "efImpus":[Ljava/lang/String;
    if-nez v1, :cond_0

    .line 2045
    return-object v0

    .line 2048
    :cond_0
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 2049
    .local v4, "impu":Ljava/lang/String;
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_1

    .line 2050
    goto :goto_1

    .line 2052
    :cond_1
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2048
    .end local v4    # "impu":Ljava/lang/String;
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2054
    :cond_3
    return-object v0
.end method

.method public getEmergencyImpu()Ljava/lang/String;
    .locals 3

    .line 2086
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    if-nez v0, :cond_0

    .line 2087
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimDataAdaptor()Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    .line 2090
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getEfImpuList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;->getEmergencyImpu(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 2091
    .local v0, "impu":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2093
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    if-nez v0, :cond_4

    .line 2094
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2095
    const-string/jumbo v0, "sip:anonymous@anonymous.invalid"

    goto :goto_0

    .line 2096
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2

    .line 2098
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpuFromMsisdn()Ljava/lang/String;

    move-result-object v0

    .line 2099
    if-nez v0, :cond_4

    .line 2100
    const-string/jumbo v0, "sip:anonymous@anonymous.invalid"

    goto :goto_0

    .line 2102
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_3

    .line 2103
    const-string/jumbo v0, "sip:anonymous@anonymous.invalid"

    goto :goto_0

    .line 2105
    :cond_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpu()Ljava/lang/String;

    move-result-object v0

    .line 2109
    :cond_4
    :goto_0
    return-object v0
.end method

.method public getHighestPriorityEhplmn()Ljava/lang/String;
    .locals 1

    .line 1788
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mHighestPriorityEhplmn:Ljava/lang/String;

    return-object v0
.end method

.method public getImpi()Ljava/lang/String;
    .locals 2

    .line 1880
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpi(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getImpuFromIsim(I)Ljava/lang/String;
    .locals 3
    .param p1, "idx"    # I

    .line 2076
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIsimImpu(I)[Ljava/lang/String;

    move-result-object v0

    .line 2078
    .local v0, "impus":[Ljava/lang/String;
    if-eqz v0, :cond_1

    array-length v1, v0

    add-int/lit8 v2, p1, -0x1

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 2082
    :cond_0
    aget-object v1, v0, p1

    return-object v1

    .line 2079
    :cond_1
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getImpuFromSim()Ljava/lang/String;
    .locals 3

    .line 2058
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 2060
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v1

    if-nez v1, :cond_1

    .line 2061
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpuFromMsisdn()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpu()Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1

    .line 2064
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimDataAdaptor:Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getEfImpuList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/ISimDataAdaptor;->getImpuFromList(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 2065
    .local v1, "impu":Ljava/lang/String;
    if-nez v1, :cond_3

    .line 2066
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpuFromMsisdn()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpu()Ljava/lang/String;

    move-result-object v2

    :goto_1
    move-object v1, v2

    .line 2069
    :cond_3
    return-object v1
.end method

.method public getImsi()Ljava/lang/String;
    .locals 2

    .line 1843
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v0

    .line 1845
    .local v0, "tmpImsi":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1846
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mImsi:Ljava/lang/String;

    .line 1848
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mImsi:Ljava/lang/String;

    return-object v1
.end method

.method public getImsiFromImpi()Ljava/lang/String;
    .locals 1

    .line 1853
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mImsiFromImpi:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1854
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1856
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mImsiFromImpi:Ljava/lang/String;

    return-object v0
.end method

.method public getIsimAuthentication(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "nonce"    # Ljava/lang/String;

    .line 708
    const/4 v0, 0x0

    .line 710
    .local v0, "appType":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isIsimLoaded()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 711
    const/4 v0, 0x5

    goto :goto_0

    .line 712
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isIsimLoaded()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 713
    const/4 v0, 0x2

    .line 715
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getIsimAuthentication(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getIsimAuthentication(Ljava/lang/String;I)Ljava/lang/String;
    .locals 11
    .param p1, "nonce"    # Ljava/lang/String;
    .param p2, "appType"    # I

    .line 721
    const/16 v0, 0x81

    .line 722
    .local v0, "authType":I
    const/4 v1, 0x0

    const-string v2, "SimManager"

    if-eqz p2, :cond_7

    if-eqz p1, :cond_7

    .line 723
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    rem-int/2addr v3, v4

    if-eqz v3, :cond_0

    goto/16 :goto_3

    .line 728
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " getIsimAuthentication calling - AppType : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 730
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    div-int/2addr v3, v4

    new-array v3, v3, [B

    .line 731
    .local v3, "hexBytes":[B
    const/4 v5, 0x0

    .line 732
    .local v5, "j":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_1

    .line 733
    add-int/lit8 v7, v5, 0x1

    .end local v5    # "j":I
    .local v7, "j":I
    add-int/lit8 v8, v6, 0x2

    invoke-virtual {p1, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x10

    invoke-static {v8, v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v8

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v3, v5

    .line 732
    add-int/lit8 v6, v6, 0x2

    move v5, v7

    goto :goto_0

    .line 736
    .end local v6    # "i":I
    .end local v7    # "j":I
    .restart local v5    # "j":I
    :cond_1
    const v6, 0x10000020

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget v8, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",REQ ISIM AUTH"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 737
    invoke-static {v3, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    .line 738
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v7

    invoke-interface {v6, v7, p2, v0, p1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getIccAuthentication(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 740
    .local v6, "result":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "result: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v7

    const v8, 0x10000021

    const-string v9, "null"

    if-eqz v7, :cond_3

    const-string v7, "2wQAAAAAAAA="

    invoke-static {v6, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 746
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v6, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 747
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "slot["

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] getIsimAuthentication result:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 748
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",getIsimAuthentication result:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 749
    const-string v1, "mGI="

    .line 750
    .end local v6    # "result":Ljava/lang/String;
    .local v1, "result":Ljava/lang/String;
    return-object v1

    .line 753
    .end local v1    # "result":Ljava/lang/String;
    .restart local v6    # "result":Ljava/lang/String;
    :cond_3
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-static {v6, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto/16 :goto_2

    .line 757
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",LEN:"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 760
    invoke-static {v6, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 761
    .local v1, "resultBytes":[B
    new-instance v7, Ljava/lang/StringBuilder;

    array-length v8, v1

    mul-int/2addr v8, v4

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v4, v7

    .line 762
    .local v4, "ret":Ljava/lang/StringBuilder;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "resultBytes.length: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v8, v1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    array-length v8, v1

    if-ge v7, v8, :cond_5

    .line 765
    aget-byte v8, v1, v7

    shr-int/lit8 v8, v8, 0x4

    and-int/lit8 v8, v8, 0xf

    .line 766
    .local v8, "b":I
    const-string v9, "0123456789abcdef"

    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 767
    aget-byte v10, v1, v7

    and-int/lit8 v8, v10, 0xf

    .line 768
    invoke-virtual {v9, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 763
    .end local v8    # "b":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 770
    .end local v7    # "i":I
    :cond_5
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 771
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "decoded result : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 772
    return-object v6

    .line 754
    .end local v1    # "resultBytes":[B
    .end local v4    # "ret":Ljava/lang/StringBuilder;
    :cond_6
    :goto_2
    const-string v4, "getIccAuthentication failed"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 755
    return-object v1

    .line 724
    .end local v3    # "hexBytes":[B
    .end local v5    # "j":I
    .end local v6    # "result":Ljava/lang/String;
    :cond_7
    :goto_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Wrong parameter - AppType : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " nonce : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    return-object v1
.end method

.method public getLine1Number()Ljava/lang/String;
    .locals 1

    .line 1838
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMnoInfo()Landroid/content/ContentValues;
    .locals 1

    .line 2273
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    return-object v0
.end method

.method public getMsisdn()Ljava/lang/String;
    .locals 2

    .line 1834
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getMsisdn(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMvnoName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .line 2139
    const-string v0, ""

    .line 2140
    .local v0, "mvnoname":Ljava/lang/String;
    sget-char v1, Lcom/sec/internal/ims/util/Mno;->MVNO_DELIMITER:C

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 2141
    .local v1, "delimiterPos":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 2142
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 2144
    :cond_0
    return-object v0
.end method

.method public getNetMno()Lcom/sec/internal/ims/util/Mno;
    .locals 1

    .line 2119
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetMno:Lcom/sec/internal/ims/util/Mno;

    return-object v0
.end method

.method public getRilSimOperator()Ljava/lang/String;
    .locals 4

    .line 567
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string/jumbo v2, "ril.simoperator"

    const-string v3, "ETC"

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 568
    .local v0, "simOp":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRilSimOperator: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SimManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    return-object v0
.end method

.method public getSimEmergencyDomain()Ljava/lang/String;
    .locals 3

    .line 2149
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v1, "CscImsSettings"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 2150
    .local v0, "cscImsSetting":Ljava/lang/Integer;
    if-nez v0, :cond_0

    .line 2151
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 2153
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_1

    .line 2154
    const-string v1, ""

    return-object v1

    .line 2156
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoInfo:Landroid/content/ContentValues;

    const-string v2, "Emregencycall_Domain"

    invoke-virtual {v1, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getSimMno()Lcom/sec/internal/ims/util/Mno;
    .locals 1

    .line 2130
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMno:Lcom/sec/internal/ims/util/Mno;

    return-object v0
.end method

.method public getSimMnoName()Ljava/lang/String;
    .locals 1

    .line 2135
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimMnoName:Ljava/lang/String;

    return-object v0
.end method

.method public getSimOperator()Ljava/lang/String;
    .locals 3

    .line 582
    invoke-static {}, Lcom/sec/internal/ims/util/Mno;->getMockOperatorCode()Ljava/lang/String;

    move-result-object v0

    .line 583
    .local v0, "operator":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 584
    return-object v0

    .line 588
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManager;->getVSimOperator()Ljava/lang/String;

    move-result-object v0

    .line 589
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 590
    return-object v0

    .line 594
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object v0

    .line 595
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSimOperator: value ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SimManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    return-object v0
.end method

.method public getSimOperatorFromImpi()Ljava/lang/String;
    .locals 1

    .line 602
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mOperatorFromImpi:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 603
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 605
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mOperatorFromImpi:Ljava/lang/String;

    return-object v0
.end method

.method public getSimSerialNumber()Ljava/lang/String;
    .locals 1

    .line 1884
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimSerialNumber()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSimSlotCount()I
    .locals 1

    .line 1770
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getPhoneCount()I

    move-result v0

    return v0
.end method

.method public getSimSlotIndex()I
    .locals 1

    .line 1783
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    return v0
.end method

.method public getSimState()I
    .locals 2

    .line 1888
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    if-eqz v0, :cond_1

    .line 1889
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1890
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState()I

    move-result v0

    return v0

    .line 1892
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState(I)I

    move-result v0

    return v0

    .line 1895
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getSimpleEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;
    .locals 1

    .line 2200
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-object v0
.end method

.method public getSubscriptionId()I
    .locals 1

    .line 1775
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    if-gez v0, :cond_0

    .line 1776
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 1778
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 1632
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: what "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SimManager"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1634
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1657
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    if-nez v0, :cond_6

    .line 1658
    new-instance v0, Lcom/sec/internal/ims/imsservice/MnoMap;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/MnoMap;-><init>(Landroid/content/Context;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SimManager;->mMnoMap:Lcom/sec/internal/ims/imsservice/MnoMap;

    goto :goto_0

    .line 1653
    :cond_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->onDDSChanged(I)V

    .line 1654
    goto :goto_0

    .line 1649
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->onSoftphoneAuthFailed()V

    .line 1650
    goto :goto_0

    .line 1645
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->onSimRefresh()V

    .line 1646
    goto :goto_0

    .line 1641
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->notifyUiccChanged()V

    .line 1642
    goto :goto_0

    .line 1636
    :cond_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->onSimStateChange(Ljava/lang/String;)V

    .line 1637
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimStateChanged()V

    .line 1638
    nop

    .line 1665
    :cond_6
    :goto_0
    return-void
.end method

.method public hasIsim()Z
    .locals 9

    .line 541
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 542
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getRilSimOperator()Ljava/lang/String;

    move-result-object v1

    .line 543
    .local v1, "simOp":Ljava/lang/String;
    const-string/jumbo v2, "ro.boot.hardware"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 544
    .local v2, "hwVendor":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const-string v4, "SimManager"

    const/4 v5, 0x0

    if-ne v0, v3, :cond_2

    const-string v3, "SKCTN"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "SKCTD"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 545
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string/jumbo v3, "qcom"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "mt"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 546
    :cond_1
    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v6, "hasIsim: watch data SIM. treat it as USIM(by SKT operator)"

    invoke-static {v4, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 547
    return v5

    .line 549
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SAFARICOM_KENYA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_3

    .line 550
    const-string v3, "hasIsim safariCom_kenya : false"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    return v5

    .line 554
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isISimAppPresent()Z

    move-result v3

    .line 555
    .local v3, "hasIsim":Z
    iget v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "hasIsim: ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, "]"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 557
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    iget v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 558
    const-string/jumbo v7, "use_usim_on_invalid_isim"

    invoke-static {v4, v6, v7, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 559
    if-eqz v3, :cond_5

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    if-eqz v4, :cond_4

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isISimDataValid()Z

    move-result v4

    if-eqz v4, :cond_5

    :cond_4
    const/4 v5, 0x1

    :cond_5
    move v3, v5

    .line 563
    :cond_6
    return v3
.end method

.method public hasNoSim()Z
    .locals 2

    .line 475
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hasVsim()Z
    .locals 1

    .line 573
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManager;->getVSimOperator()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method protected initializeSimState()V
    .locals 7

    .line 1443
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsCrashSimEvent:Z

    .line 1444
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->readSimStateProperty()Ljava/lang/String;

    move-result-object v1

    .line 1445
    .local v1, "simState":Ljava/lang/String;
    iget v2, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initializeSimState (gsm.sim.state) : =  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SimManager"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1446
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "LOADED"

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v2, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "ABSENT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v6

    goto :goto_1

    :sswitch_1
    const-string v2, "UNKNOWN"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :sswitch_2
    const-string v0, "LOCKED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v5

    goto :goto_1

    :sswitch_3
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_2

    if-eq v0, v6, :cond_2

    if-eq v0, v5, :cond_2

    if-eq v0, v4, :cond_1

    goto :goto_2

    .line 1455
    :cond_1
    iput-boolean v6, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsCrashSimEvent:Z

    .line 1456
    invoke-virtual {p0, v6, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessage(Landroid/os/Message;)Z

    goto :goto_2

    .line 1450
    :cond_2
    invoke-virtual {p0, v6, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessage(Landroid/os/Message;)Z

    .line 1451
    nop

    .line 1459
    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x79d7dbfb -> :sswitch_3
        -0x79d6d8f6 -> :sswitch_2
        0x19d1382a -> :sswitch_1
        0x72b3d739 -> :sswitch_0
    .end sparse-switch
.end method

.method public isGBASupported()Z
    .locals 4

    .line 630
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    const-string v1, "45001"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 631
    const/4 v0, 0x1

    return v0

    .line 634
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v0

    if-nez v0, :cond_1

    .line 635
    const/4 v0, 0x0

    return v0

    .line 638
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isGbaSupported(I)Z

    move-result v0

    .line 640
    .local v0, "isGbaSupported":Z
    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isGbaSupported ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SimManager"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 641
    return v0
.end method

.method public isISimDataValid()Z
    .locals 1

    .line 646
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getISimDataValidity()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isIsimLoaded()Z
    .locals 6

    .line 1810
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1811
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->getRilSimOperator()Ljava/lang/String;

    move-result-object v1

    .line 1812
    .local v1, "simOp":Ljava/lang/String;
    const-string/jumbo v2, "ro.boot.hardware"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1813
    .local v2, "hwVendor":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x0

    if-ne v0, v3, :cond_2

    const-string v3, "SKCTN"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "SKCTD"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1814
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string/jumbo v3, "qcom"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "mt"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1815
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v5, "isIsimLoaded: watch data SIM. treat it as USIM(by SKT operator)"

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1816
    return v4

    .line 1818
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SAFARICOM_KENYA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_3

    .line 1819
    return v4

    .line 1825
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->H3G_DK:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    .line 1826
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isLatin()Z

    move-result v3

    if-nez v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->AIRTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v3, :cond_5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ROBI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_4

    goto :goto_0

    .line 1830
    :cond_4
    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    return v3

    .line 1827
    :cond_5
    :goto_0
    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    if-eqz v3, :cond_6

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->isISimDataValid()Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v4, 0x1

    :cond_6
    return v4
.end method

.method public isLabSimCard()Z
    .locals 2

    .line 610
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isLabSimCard: state ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "] isLabSim ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mLabSimCard:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SimManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mLabSimCard:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isOutBoundSIM()Z
    .locals 2

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isOutBoundSIM: state ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "] isOutBoundSIM ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsOutBoundSIM:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SimManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsOutBoundSIM:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSimAvailable()Z
    .locals 2

    .line 469
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mSimState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsimLoaded:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", hasIsim():"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 470
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 469
    const-string v1, "SimManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mIsimLoaded:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSimLoaded()Z
    .locals 2

    .line 1806
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isValidSimOperator(Ljava/lang/String;)Z
    .locals 4
    .param p1, "operator"    # Ljava/lang/String;

    .line 699
    const/4 v0, 0x1

    .line 700
    .local v0, "simOpValid":Z
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    .line 701
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v2, "SimManager"

    const-string v3, "isValidSimOperator: operator is invalid"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 702
    const/4 v0, 0x0

    .line 704
    :cond_1
    return v0
.end method

.method public notifyDDSChanged(I)V
    .locals 2
    .param p1, "defaultPhoneId"    # I

    .line 1745
    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->sendMessage(Landroid/os/Message;)Z

    .line 1746
    return-void
.end method

.method public registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 3
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 372
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    const-string v1, "SimManager"

    const-string v2, "Register for sim ready"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 373
    new-instance v0, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 374
    .local v0, "register":Lcom/sec/internal/ims/util/Registrant;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimReadyRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 376
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReadyAlreadyDone:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-ne v1, v2, :cond_0

    .line 377
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->needImsUpUknownState()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 378
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/Registrant;->notifyResult(Ljava/lang/Object;)V

    .line 380
    :cond_1
    return-void
.end method

.method public registerForSimRefresh(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 430
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRefreshRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 431
    return-void
.end method

.method public registerForSimRemoved(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 445
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimRemovedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 446
    return-void
.end method

.method public registerForSimStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 457
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimStateChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 458
    return-void
.end method

.method public registerForUiccChanged(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 419
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mUiccChangedRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 420
    return-void
.end method

.method public registerSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/internal/ims/imsservice/ISimEventListener;

    .line 1864
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mEventListeners:Ljava/util/List;

    monitor-enter v0

    .line 1865
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mEventListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1866
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1868
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->notifySimReadyAlreadyDone:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->UNKNOWN:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v0, v1, :cond_1

    .line 1869
    iget v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimState:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    sget-object v2, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->LOADED:Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;

    if-eq v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/imsservice/ISimEventListener;->onReady(IZ)V

    .line 1871
    :cond_1
    return-void

    .line 1866
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public requestIsimAuthentication(Ljava/lang/String;ILandroid/os/Message;)V
    .locals 3
    .param p1, "nonce"    # Ljava/lang/String;
    .param p2, "appType"    # I
    .param p3, "response"    # Landroid/os/Message;

    .line 776
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/SimManager;->getIsimAuthentication(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 777
    .local v0, "result":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 778
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    iput-object v1, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 779
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 781
    :cond_0
    return-void
.end method

.method public requestIsimAuthentication(Ljava/lang/String;Landroid/os/Message;)V
    .locals 3
    .param p1, "nonce"    # Ljava/lang/String;
    .param p2, "response"    # Landroid/os/Message;

    .line 784
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/SimManager;->getIsimAuthentication(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 785
    .local v0, "result":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 786
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    iput-object v1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 787
    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    .line 789
    :cond_0
    return-void
.end method

.method public requestSoftphoneAuthentication(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;I)V
    .locals 3
    .param p1, "nonce"    # Ljava/lang/String;
    .param p2, "impi"    # Ljava/lang/String;
    .param p3, "response"    # Landroid/os/Message;
    .param p4, "id"    # I

    .line 794
    new-instance v0, Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    invoke-direct {v0, p1, p4, p2, p3}, Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/os/Message;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSoftphoneAccount:Lcom/sec/internal/ims/imsservice/SimManager$SoftphoneAccount;

    .line 795
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestSoftphoneAuthentication, id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SimManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 796
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",REQ AUTH"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x10000030

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 798
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.imsservice.REQUEST_AKA_CHALLENGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 799
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "nonce"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 800
    const-string v1, "impi"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 801
    const-string v1, "id"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 802
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/ims/extensions/ContextExt;->ALL:Landroid/os/UserHandle;

    invoke-static {v1, v0, v2}, Lcom/sec/ims/extensions/ContextExt;->sendBroadcastAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 803
    return-void
.end method

.method public setIsimLoaded()V
    .locals 1

    .line 479
    const-string v0, "ISIM_LOADED"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->onSimStateChange(Ljava/lang/String;)V

    .line 480
    return-void
.end method

.method public setNetworkMode(I)V
    .locals 2
    .param p1, "networkMode"    # I

    .line 2204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setNetworkMode: simSlot["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] networkMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SimManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2205
    iput p1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mNetworkMode:I

    .line 2206
    return-void
.end method

.method public setSimRefreshed()V
    .locals 2

    .line 577
    const-string v0, "SimManager"

    const-string/jumbo v1, "setSimRefreshed:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    return-void
.end method

.method public declared-synchronized setSubscriptionInfo(Landroid/telephony/SubscriptionInfo;)V
    .locals 4
    .param p1, "subInfo"    # Landroid/telephony/SubscriptionInfo;

    monitor-enter p0

    .line 1792
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1793
    const-string v0, "SimManager"

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setSubscriptionInfo : mSubscriptionId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " => "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1794
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mSimSlot : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " => "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1795
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1793
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1796
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSubscriptionId:I

    .line 1797
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    .line 1798
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getEhplmns()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    .line 1799
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1800
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/-$$Lambda$SimManager$KZwVr8KaWq3lJ2lRA3hAYdMJImM;->INSTANCE:Lcom/sec/internal/ims/imsservice/-$$Lambda$SimManager$KZwVr8KaWq3lJ2lRA3hAYdMJImM;

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mHighestPriorityEhplmn:Ljava/lang/String;

    .line 1801
    const-string v0, "SimManager"

    iget v1, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mSimSlot:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Stored EHPLMN ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/SimManager;->mHighestPriorityEhplmn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1803
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    monitor-exit p0

    return-void

    .line 1791
    .end local p1    # "subInfo":Landroid/telephony/SubscriptionInfo;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
