.class public abstract Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;
.super Landroid/os/Handler;
.source "WorkflowBaseImpl.java"

# interfaces
.implements Lcom/sec/internal/ims/aec/workflow/IWorkflowBaseImpl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    }
.end annotation


# static fields
.field protected static final CHARSET:Ljava/lang/String; = "utf-8"

.field protected static final HANDLE_AEC_WORKFLOW_COMPLETED:I = 0x3eb

.field protected static final HANDLE_AEC_WORKFLOW_EAP_CHALLENGE_RESP_COMPLETED:I = 0x3ed

.field protected static final HANDLE_AEC_WORKFLOW_EAP_CHALLENGE_RESP_WAIT:I = 0x3ec

.field protected static final HANDLE_AEC_WORKFLOW_REQUEST_PUSH_MSG_TOKEN:I = 0x3ee

.field protected static final HANDLE_AEC_WORKFLOW_START:I = 0x3e9

.field protected static final HANDLE_AEC_WORKFLOW_START_PDN_REQUEST:I = 0x3ef

.field protected static final HANDLE_AEC_WORKFLOW_STOP:I = 0x3ea

.field protected static final HANDLE_AEC_WORKFLOW_STOP_PDN_REQUEST:I = 0x3f0

.field protected static final MAX_TRY_COUNT:I = 0x3

.field private static final SHIP_BUILD:Z

.field protected static final TIMEOUT_PUSH_MSG:I = 0x7530

.field protected static final TIMEOUT_WAKELOCK:I = 0x15f90

.field protected static final TIMESTAMP_FORMAT:Ljava/lang/String; = "EEE, dd MMM yyyy HH:mm:ss ZZZZ"


# instance fields
.field protected final LOG_TAG:Ljava/lang/String;

.field protected mAppID:Ljava/lang/String;

.field protected mCalcEapAka:Lcom/sec/internal/ims/aec/util/CalcEapAka;

.field protected mConnMgr:Landroid/net/ConnectivityManager;

.field protected final mContext:Landroid/content/Context;

.field private mDataRoamingStateListener:Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;

.field protected mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field protected mFcmListener:Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;

.field protected mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

.field protected mIsEntitlementOngoing:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mIsPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mIsSharedAkaToken:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mIsValidEntitlement:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected mLastUserAction:I

.field protected final mModuleHandler:Landroid/os/Handler;

.field protected mNetwork:Landroid/net/Network;

.field protected mParserAdapter:Lcom/sec/internal/ims/aec/AECParser;

.field private mPdnStateListener:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

.field protected final mPhoneId:I

.field protected mPowerController:Lcom/sec/internal/ims/aec/util/PowerController;

.field protected mPsDataOffExempt:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

.field protected mPsDataRoamingExempt:Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;

.field protected mPushTokenState:Ljava/lang/String;

.field protected mSPSettings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

.field protected mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

.field protected mTelephonyMgr:Landroid/telephony/TelephonyManager;

.field protected mTokenValidityTimeoutIntent:Landroid/app/PendingIntent;

.field protected mTryCnt:I

.field protected mTryCntNoAnswer:I

.field protected mUrl:Ljava/lang/String;

.field private mValidityTimeoutReceiver:Landroid/content/BroadcastReceiver;

.field protected mVersionValidityTimeoutIntent:Landroid/app/PendingIntent;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 64
    const-string/jumbo v0, "ro.product_ship"

    const-string v1, "false"

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->SHIP_BUILD:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;ILjava/lang/String;)V
    .locals 2
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "moduleHandler"    # Landroid/os/Handler;
    .param p4, "phoneId"    # I
    .param p5, "logTag"    # Ljava/lang/String;

    .line 122
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 104
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mLastUserAction:I

    .line 105
    const/4 v0, 0x3

    iput v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTryCnt:I

    .line 106
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTryCntNoAnswer:I

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    .line 109
    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mNetwork:Landroid/net/Network;

    .line 110
    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTelephonyMgr:Landroid/telephony/TelephonyManager;

    .line 112
    const-string v1, "ap2003,ap2004,ap2005"

    iput-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mAppID:Ljava/lang/String;

    .line 113
    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mUrl:Ljava/lang/String;

    .line 114
    const-string v1, "NOT_READY"

    iput-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPushTokenState:Ljava/lang/String;

    .line 116
    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    .line 117
    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTokenValidityTimeoutIntent:Landroid/app/PendingIntent;

    .line 118
    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mVersionValidityTimeoutIntent:Landroid/app/PendingIntent;

    .line 192
    new-instance v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$1;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPdnStateListener:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

    .line 215
    new-instance v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$2;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mDataRoamingStateListener:Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;

    .line 1097
    new-instance v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$3;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mValidityTimeoutReceiver:Landroid/content/BroadcastReceiver;

    .line 123
    iput-object p2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    .line 124
    iput-object p3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mModuleHandler:Landroid/os/Handler;

    .line 125
    iput p4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    .line 126
    iput-object p5, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    .line 127
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    .line 63
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelVersionValidityTimer()V

    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;

    .line 63
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelTokenValidityTimer()V

    return-void
.end method

.method private cancelTokenValidityTimer()V
    .locals 3

    .line 1149
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTokenValidityTimeoutIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 1150
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v2, "cancelTokenValidityTimer"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1151
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTokenValidityTimeoutIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 1152
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTokenValidityTimeoutIntent:Landroid/app/PendingIntent;

    .line 1154
    :cond_0
    return-void
.end method

.method private cancelVersionValidityTimer()V
    .locals 3

    .line 1141
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mVersionValidityTimeoutIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 1142
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v2, "cancelVersionValidityTimer"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1143
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mVersionValidityTimeoutIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 1144
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mVersionValidityTimeoutIntent:Landroid/app/PendingIntent;

    .line 1146
    :cond_0
    return-void
.end method

.method private checkConnection()Z
    .locals 10

    .line 769
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 770
    .local v0, "activeNetwork":Landroid/net/Network;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 771
    .local v1, "activeNetworkInfo":Landroid/net/NetworkInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v2

    .line 773
    .local v2, "capabilities":Landroid/net/NetworkCapabilities;
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const/16 v5, 0xc

    .line 774
    invoke-virtual {v2, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v5, 0x10

    .line 775
    invoke-virtual {v2, v5}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    .line 777
    .local v5, "isOnline":Z
    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v6

    if-eqz v6, :cond_1

    move v6, v3

    goto :goto_1

    :cond_1
    move v6, v4

    .line 779
    .local v6, "isConnected":Z
    :goto_1
    iget-object v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "checkConnection: online ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "], connected ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "], psDataOffExempt ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 780
    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget v9, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    .line 779
    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 782
    if-eqz v6, :cond_2

    if-nez v5, :cond_3

    :cond_2
    iget-object v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-eqz v7, :cond_4

    :cond_3
    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    return v3
.end method

.method private checkMobileDataOn()Z
    .locals 4

    .line 762
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/ims/extensions/Extensions$Settings$Global;->MOBILE_DATA:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    move v0, v2

    .line 764
    .local v0, "mobileDataOn":Z
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkMobileDataOn: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 765
    return v0
.end method

.method private checkSimSwapped(Ljava/lang/String;)V
    .locals 4
    .param p1, "currentImsi"    # Ljava/lang/String;

    .line 161
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/imsi"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v3, "checkSimSwapped: identical sim, recover to the stored configuration"

    invoke-static {v0, v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 164
    :cond_0
    const-string v0, "0"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->revertDefaultConfiguration(Ljava/lang/String;)V

    .line 165
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setHttpResponse(I)V

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v3, "checkSimSwapped: sim swapped, revert to the default configuration"

    invoke-static {v0, v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 168
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    return-void
.end method

.method private createUrlByIp(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "url"    # Ljava/lang/String;

    .line 854
    sget-boolean v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->SHIP_BUILD:Z

    if-nez v0, :cond_0

    .line 855
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->makeAesUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "9014"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 856
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getAesLabUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 859
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private createUrlByIp(Ljava/net/InetAddress;)Ljava/lang/String;
    .locals 2
    .param p1, "ipAddress"    # Ljava/net/InetAddress;

    .line 863
    instance-of v0, p1, Ljava/net/Inet6Address;

    if-eqz v0, :cond_0

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->createUrlByIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 866
    :cond_0
    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->createUrlByIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getAesLabUrl()Ljava/lang/String;
    .locals 7

    .line 786
    const/4 v0, 0x0

    .line 788
    .local v0, "uri":Ljava/lang/String;
    sget-boolean v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->SHIP_BUILD:Z

    if-nez v1, :cond_0

    .line 789
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 790
    .local v1, "directory":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    const-string v3, "entitlementURL.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 792
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 794
    :try_start_0
    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 795
    .local v3, "fr":Ljava/io/FileReader;
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 796
    .local v4, "br":Ljava/io/BufferedReader;
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    .line 797
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V

    .line 798
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v3    # "fr":Ljava/io/FileReader;
    .end local v4    # "br":Ljava/io/BufferedReader;
    goto :goto_0

    .line 801
    :catch_0
    move-exception v3

    .line 802
    .local v3, "e1":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 799
    .end local v3    # "e1":Ljava/io/IOException;
    :catch_1
    move-exception v3

    .line 800
    .local v3, "e":Ljava/io/FileNotFoundException;
    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 807
    .end local v1    # "directory":Ljava/io/File;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    :cond_0
    :goto_0
    return-object v0
.end method

.method private getAesPsDataOff()Z
    .locals 2

    .line 1071
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "aes_ps_data_off"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private getAesPsDataRoaming()Z
    .locals 2

    .line 1075
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "aes_ps_data_roaming"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;
    .locals 5
    .param p1, "host"    # Ljava/lang/String;

    .line 871
    const/4 v0, 0x0

    .line 873
    .local v0, "ipAddressArray":[Ljava/net/InetAddress;
    :try_start_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->isWifiConnected()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mNetwork:Landroid/net/Network;

    if-nez v1, :cond_0

    goto :goto_0

    .line 877
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "DNS query is sent over dedicated network"

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 878
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mNetwork:Landroid/net/Network;

    invoke-virtual {v1, p1}, Landroid/net/Network;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v1

    move-object v0, v1

    goto :goto_1

    .line 874
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "DNS query is sent over default network"

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 875
    invoke-static {p1}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v1
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 882
    :goto_1
    goto :goto_2

    .line 880
    :catch_0
    move-exception v1

    .line 881
    .local v1, "e":Ljava/net/UnknownHostException;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "UnknownHostException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 883
    .end local v1    # "e":Ljava/net/UnknownHostException;
    :goto_2
    return-object v0
.end method

.method private getDate(Ljava/lang/String;)Ljava/util/Date;
    .locals 4
    .param p1, "timeStamp"    # Ljava/lang/String;

    .line 1034
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd\'T\'HH:mm:ssZZZZZ"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1035
    .local v0, "sdf":Ljava/text/SimpleDateFormat;
    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 1036
    .end local v0    # "sdf":Ljava/text/SimpleDateFormat;
    :catch_0
    move-exception v0

    .line 1037
    .local v0, "e":Ljava/text/ParseException;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ParseException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/text/ParseException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1038
    const/4 v1, 0x0

    return-object v1
.end method

.method private getDomainName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .line 838
    move-object v0, p1

    .line 839
    .local v0, "domainName":Ljava/lang/String;
    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    .line 840
    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 842
    :cond_0
    return-object v0
.end method

.method private getEntitlementVersion()Ljava/lang/String;
    .locals 3

    .line 1094
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "entitlement_version"

    const-string v2, "1.0"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private getHostName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .line 846
    const-string v0, "https?://"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 847
    .local v0, "hostName":Ljava/lang/String;
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    .line 848
    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 850
    :cond_0
    return-object v0
.end method

.method private getHttpResponse()I
    .locals 2

    .line 321
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/response"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 322
    .local v0, "response":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 323
    const/4 v1, 0x0

    return v1

    .line 325
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method private getIpAddress(Ljava/lang/String;)Ljava/util/Queue;
    .locals 6
    .param p1, "host"    # Ljava/lang/String;

    .line 887
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 888
    .local v0, "ipAddressQueue":Ljava/util/Queue;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v1

    .line 890
    .local v1, "ipAddressArray":[Ljava/net/InetAddress;
    if-eqz v1, :cond_1

    array-length v2, v1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 893
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v4, "removed server-name in TLS Client Hello"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 894
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 895
    .local v4, "inetAddress":Ljava/net/InetAddress;
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->createUrlByIp(Ljava/net/InetAddress;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 894
    .end local v4    # "inetAddress":Ljava/net/InetAddress;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 891
    :cond_1
    :goto_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->createUrlByIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 898
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getIpAddress: ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 899
    return-object v0
.end method

.method private getServiceFlowURL()Ljava/lang/String;
    .locals 2

    .line 378
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/application/vowifi/serviceflow_url"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getServiceFlowUserData()Ljava/lang/String;
    .locals 2

    .line 382
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/application/vowifi/serviceflow_userdata"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getStoredConfiguration()Landroid/os/Bundle;
    .locals 4

    .line 600
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 601
    .local v0, "bundle":Landroid/os/Bundle;
    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "phoneId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 602
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v1

    const-string/jumbo v2, "version"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 603
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v1

    const-string v2, "http_response"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 604
    nop

    .line 605
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string/jumbo v2, "volte_auto_on"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string/jumbo v2, "true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 604
    const-string/jumbo v3, "volteAutoOn"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 606
    nop

    .line 607
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string/jumbo v3, "vowifi_auto_on"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 606
    const-string/jumbo v2, "vowifiAutoOn"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 608
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v2, "root/application/volte/entitlementstatus"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v1

    const-string/jumbo v2, "volteEntitlementstatus"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 609
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVoWiFiActivationMode()I

    move-result v1

    const-string/jumbo v2, "vowifiActivationMode"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 610
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v2, "root/application/smsoip/entitlementstatus"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v1

    const-string/jumbo v2, "smsoipEntitlementstatus"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 611
    return-object v0
.end method

.method private getVoWiFiActivationMode(IIII)I
    .locals 4
    .param p1, "entitle"    # I
    .param p2, "prov"    # I
    .param p3, "tc"    # I
    .param p4, "addr"    # I

    .line 537
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 538
    return v1

    .line 539
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 540
    return v1

    .line 541
    :cond_1
    const/4 v2, 0x3

    const/4 v3, 0x1

    if-nez p1, :cond_3

    if-eq p2, v2, :cond_2

    if-eq p3, v2, :cond_2

    if-ne p4, v2, :cond_3

    :cond_2
    if-eqz p2, :cond_3

    if-eqz p3, :cond_3

    if-eqz p4, :cond_3

    .line 543
    return v3

    .line 544
    :cond_3
    if-nez p1, :cond_5

    if-eqz p2, :cond_4

    if-eqz p3, :cond_4

    if-nez p4, :cond_5

    .line 546
    :cond_4
    return v0

    .line 547
    :cond_5
    if-ne p1, v3, :cond_9

    if-eq p2, v3, :cond_6

    if-ne p2, v0, :cond_9

    :cond_6
    if-eq p3, v3, :cond_7

    if-ne p3, v0, :cond_9

    :cond_7
    if-eq p4, v3, :cond_8

    if-ne p4, v0, :cond_9

    .line 549
    :cond_8
    return v2

    .line 551
    :cond_9
    return v1
.end method

.method private initializeWorkflow()V
    .locals 6

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    .line 175
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 176
    .local v0, "mValidityTimeOutFilter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.imsservice.aec.action.VERSION_VALIDITY_TIMEOUT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 177
    const-string v1, "com.sec.imsservice.aec.action.TOKEN_VALIDITY_TIMEOUT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 178
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mValidityTimeoutReceiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 180
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPsDataOffExempt:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPdnStateListener:Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->registerForPdnStateListener(Lcom/sec/internal/ims/aec/AECPsDataOffExempt$PdnStateListener;)V

    .line 181
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPsDataRoamingExempt:Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mDataRoamingStateListener:Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;->registerForDataRoamingStateListener(Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt$DataRoamingStateListener;)V

    .line 183
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "phone"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    iput-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTelephonyMgr:Landroid/telephony/TelephonyManager;

    .line 184
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTelephonyMgr:Landroid/telephony/TelephonyManager;

    if-eqz v1, :cond_0

    .line 185
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPsDataRoamingExempt:Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 188
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mModuleHandler:Landroid/os/Handler;

    const/4 v2, 0x4

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    .line 189
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v4

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getStoredConfiguration()Landroid/os/Bundle;

    move-result-object v5

    .line 188
    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 190
    return-void
.end method

.method private makeAesUrl()Ljava/lang/String;
    .locals 8

    .line 811
    const/4 v0, 0x0

    .line 813
    .local v0, "url":Ljava/lang/String;
    sget-boolean v1, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->SHIP_BUILD:Z

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getAesLabUrl()Ljava/lang/String;

    move-result-object v0

    .line 815
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 816
    const-string v1, ""

    .local v1, "mcc":Ljava/lang/String;
    const-string v2, ""

    .line 818
    .local v2, "mnc":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mCalcEapAka:Lcom/sec/internal/ims/aec/util/CalcEapAka;

    invoke-virtual {v3}, Lcom/sec/internal/ims/aec/util/CalcEapAka;->getSimOperator()Ljava/lang/String;

    move-result-object v3

    .line 819
    .local v3, "operator":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x5

    const/4 v7, 0x3

    if-ne v4, v6, :cond_1

    .line 820
    invoke-virtual {v3, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 821
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 822
    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x6

    if-ne v4, v6, :cond_2

    .line 823
    invoke-virtual {v3, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 824
    invoke-virtual {v3, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 826
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v6, "makeAesUrl: invalid operator"

    invoke-static {v4, v6, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 829
    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 830
    const-string v4, "https://aes.mnc<MNC>.mcc<MCC>.pub.3gppnetwork.org"

    const-string v5, "<MNC>"

    invoke-virtual {v4, v5, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "<MCC>"

    invoke-virtual {v4, v5, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 834
    .end local v1    # "mcc":Ljava/lang/String;
    .end local v2    # "mnc":Ljava/lang/String;
    .end local v3    # "operator":Ljava/lang/String;
    :cond_3
    return-object v0
.end method

.method private msgToString(I)Ljava/lang/String;
    .locals 1
    .param p1, "msg"    # I

    .line 1166
    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 1204
    const-string v0, "UNKNOWN"

    .local v0, "ret":Ljava/lang/String;
    goto :goto_0

    .line 1198
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_0
    const-string v0, "HANDLE_AEC_WORKFLOW_STOP_PDN_REQUEST"

    .line 1199
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1195
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_1
    const-string v0, "HANDLE_AEC_WORKFLOW_START_PDN_REQUEST"

    .line 1196
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1201
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_2
    const-string v0, "HANDLE_AEC_WORKFLOW_REQUEST_PUSH_MSG_TOKEN"

    .line 1202
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1192
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_3
    const-string v0, "HANDLE_AEC_WORKFLOW_EAP_CHALLENGE_RESP_COMPLETED"

    .line 1193
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1189
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_4
    const-string v0, "HANDLE_AEC_WORKFLOW_EAP_CHALLENGE_RESP_WAIT"

    .line 1190
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1186
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_5
    const-string v0, "HANDLE_AEC_WORKFLOW_COMPLETED"

    .line 1187
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1183
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_6
    const-string v0, "HANDLE_AEC_WORKFLOW_STOP"

    .line 1184
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1180
    .end local v0    # "ret":Ljava/lang/String;
    :pswitch_7
    const-string v0, "HANDLE_AEC_WORKFLOW_START"

    .line 1181
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1177
    .end local v0    # "ret":Ljava/lang/String;
    :cond_0
    const-string v0, "CAN_BE_ACTIVATED"

    .line 1178
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1174
    .end local v0    # "ret":Ljava/lang/String;
    :cond_1
    const-string v0, "WEB_VIEW"

    .line 1175
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1171
    .end local v0    # "ret":Ljava/lang/String;
    :cond_2
    const-string v0, "IN_PROGRESS"

    .line 1172
    .restart local v0    # "ret":Ljava/lang/String;
    goto :goto_0

    .line 1168
    .end local v0    # "ret":Ljava/lang/String;
    :cond_3
    const-string v0, "CANNOT_BE_ACTIVATED"

    .line 1169
    .restart local v0    # "ret":Ljava/lang/String;
    nop

    .line 1206
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x3e9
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

.method private onCompletedEapChallengeResp(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 713
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 714
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v2, "onCompletedEapChallengeResp: no eap challenge response"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 716
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCompletedEapChallengeResp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 717
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->setEapChallengeResp(Ljava/lang/String;)V

    .line 718
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 719
    .local v0, "bundle":Landroid/os/Bundle;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mAppID:Ljava/lang/String;

    const-string v2, "appId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 722
    .end local v0    # "bundle":Landroid/os/Bundle;
    :goto_0
    return-void
.end method

.method private onCompletedWorkFlow()V
    .locals 5

    .line 676
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setEntitlementOngoing(Z)V

    .line 678
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelTokenValidityTimer()V

    .line 679
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelVersionValidityTimer()V

    .line 681
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 682
    const/16 v1, 0x3f0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendEmptyMessage(I)Z

    .line 685
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v1

    const/4 v2, 0x1

    const-string v3, "0"

    if-lez v1, :cond_2

    .line 686
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v1

    const/16 v4, 0xc8

    if-ne v1, v4, :cond_1

    .line 687
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 688
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setTokenValidityTimer()V

    .line 689
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setVersionValidityTimer()V

    goto :goto_0

    .line 690
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v1

    const/16 v4, 0x193

    if-ne v1, v4, :cond_4

    .line 691
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->revertDefaultConfiguration(Ljava/lang/String;)V

    goto :goto_0

    .line 693
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v1

    if-nez v1, :cond_3

    .line 694
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->revertDefaultConfiguration(Ljava/lang/String;)V

    goto :goto_0

    .line 695
    :cond_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v1

    if-gez v1, :cond_4

    .line 696
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->revertDefaultConfiguration(Ljava/lang/String;)V

    .line 699
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getStoredConfiguration()Landroid/os/Bundle;

    move-result-object v1

    .line 701
    .local v1, "bundle":Landroid/os/Bundle;
    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mLastUserAction:I

    if-ne v3, v2, :cond_5

    .line 702
    const-string v2, "lastUserAction"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 703
    iput v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mLastUserAction:I

    .line 706
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCompletedWorkFlow: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 707
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 708
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mModuleHandler:Landroid/os/Handler;

    const/4 v2, 0x4

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    .line 709
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v4

    .line 708
    invoke-virtual {p0, v2, v3, v4, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 710
    return-void
.end method

.method private onRequestEntitlement(I)V
    .locals 3
    .param p1, "version"    # I

    .line 626
    if-ltz p1, :cond_1

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->makeAesUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 627
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPowerController:Lcom/sec/internal/ims/aec/util/PowerController;

    const-wide/32 v1, 0x15f90

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/PowerController;->lock(J)V

    .line 628
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 629
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getEntitlementVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->setUserAgent(Ljava/lang/String;)V

    .line 630
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->makeAesUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHostName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->setHostName(Ljava/lang/String;)V

    .line 631
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHostName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getDomainName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getIpAddress(Ljava/lang/String;)Ljava/util/Queue;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->setUrls(Ljava/util/Queue;)V

    .line 632
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getUrls()Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mUrl:Ljava/lang/String;

    .line 634
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->doWorkflow()V

    .line 635
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPowerController:Lcom/sec/internal/ims/aec/util/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/util/PowerController;->release()V

    goto :goto_0

    .line 637
    :cond_1
    const/16 v0, 0x3ea

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendMessage(Landroid/os/Message;)Z

    .line 639
    :goto_0
    return-void
.end method

.method private onRequestPushToken()V
    .locals 3

    .line 735
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPushTokenState:Ljava/lang/String;

    const-string v1, "IN_PROGRESS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 736
    iput-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPushTokenState:Ljava/lang/String;

    .line 737
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRequestPushToken: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getPushSenderId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;I)V

    .line 738
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    const-class v2, Lcom/sec/internal/ims/aec/receiver/fcm/FcmRegistrationService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 739
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getPushSenderId()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "senderid"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 740
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 742
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method private onRequestStartPdn()V
    .locals 3

    .line 725
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->checkConnection()Z

    move-result v0

    if-nez v0, :cond_0

    .line 726
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPsDataOffExempt:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x1b

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->requestStartPdn(II)V

    .line 728
    :cond_0
    return-void
.end method

.method private onRequestStopPdn()V
    .locals 3

    .line 731
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPsDataOffExempt:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const/16 v2, 0x1b

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;->requestStopPdn(II)V

    .line 732
    return-void
.end method

.method private onStartWorkFlow()V
    .locals 4

    .line 642
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->isValidEntitlement()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 643
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "onStartWorkFlow: entitlement is valid"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 644
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->checkConnection()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 645
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onStartWorkFlow: current version "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 646
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 647
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setEntitlementOngoing(Z)V

    .line 648
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setHttpResponse(I)V

    .line 649
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onRequestEntitlement(I)V

    goto :goto_0

    .line 651
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "onStartWorkFlow: no data connection"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 653
    :goto_0
    return-void
.end method

.method private onStopWorkflow(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 656
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "onStopWorkflow"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 657
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setEntitlementOngoing(Z)V

    .line 658
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelTokenValidityTimer()V

    .line 659
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelVersionValidityTimer()V

    .line 661
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 662
    const/16 v0, 0x3f0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendEmptyMessage(I)Z

    .line 665
    :cond_0
    if-eqz p1, :cond_1

    .line 666
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mModuleHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 668
    :cond_1
    return-void
.end method

.method private onWaitEapAkaResp()V
    .locals 3

    .line 671
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "onWaitEapAkaResp"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 672
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setEntitlementOngoing(Z)V

    .line 673
    return-void
.end method

.method private pushTokenSave(Ljava/lang/String;)V
    .locals 4
    .param p1, "token"    # Ljava/lang/String;

    .line 407
    sget-boolean v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->SHIP_BUILD:Z

    if-nez v0, :cond_0

    .line 409
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 410
    .local v0, "directory":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "notification registration token.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 411
    .local v1, "file":Ljava/io/File;
    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 412
    .local v2, "fw":Ljava/io/FileWriter;
    invoke-virtual {v2, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 413
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 416
    .end local v0    # "directory":Ljava/io/File;
    .end local v1    # "file":Ljava/io/File;
    .end local v2    # "fw":Ljava/io/FileWriter;
    goto :goto_0

    .line 414
    :catch_0
    move-exception v0

    .line 415
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pushTokenSave: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 418
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/push-notif-token"

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    return-void
.end method

.method private registerPushMsgListener()V
    .locals 2

    .line 422
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getFcmHandler()Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mFcmListener:Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->registerFcmEventListener(Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;)V

    .line 423
    return-void
.end method

.method private revertDefaultConfiguration(Ljava/lang/String;)V
    .locals 4
    .param p1, "version"    # Ljava/lang/String;

    .line 615
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/vers/version"

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string v1, "0"

    const-string/jumbo v2, "root/vers/validity"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string v2, ""

    const-string/jumbo v3, "root/token/token"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v3, "root/token/validity"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v3, "root/application/volte/entitlementstatus"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v3, "root/application/vowifi/entitlementstatus"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 621
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v3, "root/application/smsoip/entitlementstatus"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 622
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/push-notif-token"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 623
    return-void
.end method

.method private setDefaultVersion()V
    .locals 3

    .line 1058
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/vers/version"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 1059
    return-void
.end method

.method private setTokenValidityTimer()V
    .locals 8

    .line 1128
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/token/validity"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v0

    .line 1129
    .local v0, "period":I
    if-lez v0, :cond_0

    .line 1130
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setTokenValidityTimer: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " sec"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1131
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.imsservice.aec.action.TOKEN_VALIDITY_TIMEOUT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1132
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/high16 v4, 0x8000000

    invoke-static {v2, v3, v1, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTokenValidityTimeoutIntent:Landroid/app/PendingIntent;

    .line 1134
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTokenValidityTimeoutIntent:Landroid/app/PendingIntent;

    int-to-long v4, v0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 1135
    .end local v1    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 1136
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v3, "setTokenValidityTimer: no limitation of duration."

    invoke-static {v1, v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1138
    :goto_0
    return-void
.end method

.method private setVersionValidityTimer()V
    .locals 8

    .line 1115
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/vers/validity"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v0

    .line 1116
    .local v0, "period":I
    if-lez v0, :cond_0

    .line 1117
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setVersionValidityTimer: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " sec"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1118
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.imsservice.aec.action.VERSION_VALIDITY_TIMEOUT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1119
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/high16 v4, 0x8000000

    invoke-static {v2, v3, v1, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mVersionValidityTimeoutIntent:Landroid/app/PendingIntent;

    .line 1121
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mVersionValidityTimeoutIntent:Landroid/app/PendingIntent;

    int-to-long v4, v0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 1122
    .end local v1    # "intent":Landroid/content/Intent;
    goto :goto_0

    .line 1123
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v3, "setVersionValidityTimer: no limitation of duration."

    invoke-static {v1, v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1125
    :goto_0
    return-void
.end method

.method private showNetworkErrorPopup()V
    .locals 3

    .line 504
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "showNetworkErrorPopup"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 506
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    const-class v2, Lcom/sec/internal/ims/aec/AECPopupDialog;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 507
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 509
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 510
    return-void
.end method

.method private unRegisterPushMsgListener()V
    .locals 2

    .line 426
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getFcmHandler()Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mFcmListener:Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/fcm/FcmHandler;->unRegisterFcmEventListener(Lcom/sec/internal/ims/entitlement/fcm/IFcmEventListener;)V

    .line 427
    return-void
.end method


# virtual methods
.method public bootCompleted()V
    .locals 1

    .line 259
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v0

    if-nez v0, :cond_0

    .line 260
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 261
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 263
    :cond_0
    return-void
.end method

.method public changeConnectivity()V
    .locals 1

    .line 315
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->checkConnection()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 318
    :cond_0
    return-void
.end method

.method public clearAkaToken()V
    .locals 3

    .line 1053
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string v1, ""

    const-string/jumbo v2, "root/token/token"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 1054
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v2, "root/token/validity"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 1055
    return-void
.end method

.method public clearResource()V
    .locals 1

    .line 364
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECHttpController;->close()V

    .line 365
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPowerController:Lcom/sec/internal/ims/aec/util/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/util/PowerController;->release()V

    .line 367
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelTokenValidityTimer()V

    .line 368
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->cancelVersionValidityTimer()V

    .line 369
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->unRegisterPushMsgListener()V

    .line 370
    return-void
.end method

.method abstract doWorkflow()V
.end method

.method public dump()V
    .locals 3

    .line 1158
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 1159
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "> History:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 1160
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 1161
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 1162
    return-void
.end method

.method public getAkaToken()Ljava/lang/String;
    .locals 2

    .line 1048
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/token/token"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEntitlementForSMSoIp()Z
    .locals 2

    .line 1090
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "entitlement_for_smsoip"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getEntitlementForVoLte()Z
    .locals 2

    .line 1080
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "entitlement_for_volte"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getEntitlementForVoWiFi()Z
    .locals 2

    .line 1085
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "entitlement_for_vowifi"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method protected getHttpGetResponse(Ljava/lang/String;)Lcom/sec/internal/ims/aec/AECHttpController$Response;
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 935
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpHeaders()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;->setHeaders(Ljava/util/Map;)V

    .line 936
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpParams()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;->setParams(Ljava/util/Map;)V

    .line 937
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->isWifiConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mNetwork:Landroid/net/Network;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;->setNetwork(Landroid/net/Network;)V

    .line 938
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/aec/AECHttpController;->getURLConnection(Ljava/lang/String;)Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v0

    .line 939
    .local v0, "response":Lcom/sec/internal/ims/aec/AECHttpController$Response;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/AECHttpController;->close()V

    .line 940
    return-object v0
.end method

.method protected getHttpPostResponse(Ljava/lang/String;)Lcom/sec/internal/ims/aec/AECHttpController$Response;
    .locals 2
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 944
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpHeaders()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;->setHeaders(Ljava/util/Map;)V

    .line 945
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpPostData()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;->setPostData(Lorg/json/JSONObject;)V

    .line 946
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->isWifiConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mNetwork:Landroid/net/Network;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;->setNetwork(Landroid/net/Network;)V

    .line 947
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/aec/AECHttpController;->postURLConnection(Ljava/lang/String;)Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v0

    .line 948
    .local v0, "response":Lcom/sec/internal/ims/aec/AECHttpController$Response;
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/aec/AECHttpController;->close()V

    .line 949
    return-object v0
.end method

.method public getPushSenderId()Ljava/lang/String;
    .locals 2

    .line 374
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "aes_push_senderid"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSMSoIpEntitlementStatus()Z
    .locals 2

    .line 514
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/application/smsoip/entitlementstatus"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method getServiceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "applicationId"    # Ljava/lang/String;

    .line 903
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    :cond_0
    goto :goto_0

    :pswitch_0
    const-string v0, "ap2005"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :pswitch_1
    const-string v0, "ap2004"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :pswitch_2
    const-string v0, "ap2003"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    .line 911
    return-object p1

    .line 909
    :cond_1
    const-string/jumbo v0, "smsoip"

    return-object v0

    .line 907
    :cond_2
    const-string/jumbo v0, "vowifi"

    return-object v0

    .line 905
    :cond_3
    const-string/jumbo v0, "volte"

    return-object v0

    :pswitch_data_0
    .packed-switch -0x54382e90
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected getTimeStamp()Ljava/lang/String;
    .locals 2

    .line 1043
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/timestamp"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getVersion()I
    .locals 2

    .line 1062
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/vers/version"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1063
    .local v0, "version":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1064
    const-string v0, "0"

    .line 1067
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method public getVoLteEntitlementStatus()Z
    .locals 2

    .line 519
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/application/volte/entitlementstatus"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getVoWiFiActivationMode()I
    .locals 5

    .line 529
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/application/vowifi/entitlementstatus"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v0

    .line 530
    .local v0, "entitle":I
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v2, "root/application/vowifi/provstatus"

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v1

    .line 531
    .local v1, "prov":I
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v3, "root/application/vowifi/tc_status"

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v2

    .line 532
    .local v2, "tc":I
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v4, "root/application/vowifi/addrstatus"

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getIntValue(Ljava/lang/String;)I

    move-result v3

    .line 533
    .local v3, "addr":I
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVoWiFiActivationMode(IIII)I

    move-result v4

    return v4
.end method

.method public getVoWiFiEntitlementStatus()Z
    .locals 2

    .line 524
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVoWiFiActivationMode()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getVoWiFiPopupMessage()Ljava/lang/String;
    .locals 2

    .line 558
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVoWiFiActivationMode()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 566
    const-string v0, "no messages"

    .local v0, "msg":Ljava/lang/String;
    goto :goto_0

    .line 563
    .end local v0    # "msg":Ljava/lang/String;
    :cond_0
    const-string v0, "Your services are in progress"

    .line 564
    .restart local v0    # "msg":Ljava/lang/String;
    goto :goto_0

    .line 560
    .end local v0    # "msg":Ljava/lang/String;
    :cond_1
    const-string v0, "Your services can not be activated"

    .line 561
    .restart local v0    # "msg":Ljava/lang/String;
    nop

    .line 569
    :goto_0
    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 226
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->msgToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 227
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 247
    :pswitch_0
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onRequestStopPdn()V

    .line 248
    goto :goto_0

    .line 244
    :pswitch_1
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onRequestStartPdn()V

    .line 245
    goto :goto_0

    .line 250
    :pswitch_2
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onRequestPushToken()V

    .line 251
    goto :goto_0

    .line 241
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onCompletedEapChallengeResp(Landroid/os/Message;)V

    .line 242
    goto :goto_0

    .line 238
    :pswitch_4
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onWaitEapAkaResp()V

    .line 239
    goto :goto_0

    .line 235
    :pswitch_5
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onCompletedWorkFlow()V

    .line 236
    goto :goto_0

    .line 232
    :pswitch_6
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onStopWorkflow(Landroid/os/Message;)V

    .line 233
    goto :goto_0

    .line 229
    :pswitch_7
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->onStartWorkFlow()V

    .line 230
    nop

    .line 255
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3e9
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

.method handleNotOkResponse(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;)Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    .locals 10
    .param p1, "initialize"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    .param p2, "fetchEapId"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    .param p3, "finish"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;

    .line 953
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getStatusCode()I

    move-result v0

    .line 954
    .local v0, "responseCode":I
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleNotOkResponse: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 956
    move-object v1, p1

    .line 957
    .local v1, "next":Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 959
    if-eqz v0, :cond_5

    const/16 v3, 0x190

    if-eq v0, v3, :cond_4

    const/16 v3, 0x19f

    if-eq v0, v3, :cond_4

    const/16 v3, 0x1f4

    if-eq v0, v3, :cond_4

    const/16 v3, 0x1f7

    if-eq v0, v3, :cond_1

    const/16 v2, 0x1ff

    if-eq v0, v2, :cond_0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 962
    :cond_0
    :pswitch_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->clearAkaToken()V

    .line 963
    move-object v1, p2

    .line 964
    goto/16 :goto_1

    .line 979
    :cond_1
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v3}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getHeader()Ljava/util/Map;

    move-result-object v3

    const-string v4, "Retry-After"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 980
    .local v3, "ra":Ljava/lang/String;
    const-string v4, "[0-9]+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 981
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v4, v2

    .local v4, "raTime":J
    goto :goto_0

    .line 984
    .end local v4    # "raTime":J
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v4}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getHttpResponse()Lcom/sec/internal/ims/aec/AECHttpController$Response;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/aec/AECHttpController$Response;->getHeader()Ljava/util/Map;

    move-result-object v4

    const-string v5, "Date"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 985
    .local v2, "date":Ljava/lang/String;
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string v5, "EEE, dd MMM yyyy HH:mm:ss ZZZZ"

    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v4, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 987
    .local v4, "dateFormat":Ljava/text/SimpleDateFormat;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    .line 988
    .local v5, "cal":Ljava/util/Calendar;
    invoke-virtual {v4, v3}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 989
    invoke-virtual {v5}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    .line 990
    .local v6, "raTime":J
    invoke-virtual {v4, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 991
    invoke-virtual {v5}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    sub-long/2addr v6, v8

    move-wide v4, v6

    .line 993
    .end local v2    # "date":Ljava/lang/String;
    .end local v5    # "cal":Ljava/util/Calendar;
    .end local v6    # "raTime":J
    .local v4, "raTime":J
    :goto_0
    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-gtz v2, :cond_3

    .line 994
    const-wide/16 v4, 0xa

    .line 996
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Retry-After: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " sec"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v2, v6, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 997
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPowerController:Lcom/sec/internal/ims/aec/util/PowerController;

    const-wide/16 v6, 0x3e8

    mul-long/2addr v6, v4

    invoke-virtual {v2, v6, v7}, Lcom/sec/internal/ims/aec/util/PowerController;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1002
    .end local v3    # "ra":Ljava/lang/String;
    goto/16 :goto_1

    .line 998
    .end local v4    # "raTime":J
    :catch_0
    move-exception v2

    .line 999
    .local v2, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid Retry-After Header: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1000
    move-object v1, p3

    .line 1001
    goto :goto_1

    .line 971
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_4
    :pswitch_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->clearAkaToken()V

    .line 972
    move-object v1, p3

    .line 973
    goto :goto_1

    .line 1006
    :cond_5
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->clearAkaToken()V

    .line 1007
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    const-string v3, ""

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/aec/AECSharedInfo;->setEapChallengeResp(Ljava/lang/String;)V

    .line 1008
    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTryCntNoAnswer:I

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_6

    .line 1009
    add-int/2addr v2, v4

    iput v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTryCntNoAnswer:I

    .line 1010
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v4, "try again with the same ip address"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1011
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    goto :goto_1

    .line 1013
    :cond_6
    iput v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTryCntNoAnswer:I

    .line 1014
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getUrls()Ljava/util/Queue;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mUrl:Ljava/lang/String;

    .line 1015
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mUrl:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 1016
    move-object v1, p3

    .line 1017
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v4, "finish due to no ip address"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1018
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    goto :goto_1

    .line 1020
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v4, "try again with the next ip address"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->e(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1021
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 1028
    :goto_1
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x193
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected initHttpGetInfo()V
    .locals 4

    .line 916
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->initHttpGetInfo()V

    .line 918
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    sget-object v1, Lcom/sec/internal/ims/aec/AECNamespace$Build;->TERMINAL_VENDOR:Ljava/lang/String;

    const-string/jumbo v2, "terminal_vendor"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    sget-object v1, Lcom/sec/internal/ims/aec/AECNamespace$Build;->TERMINAL_MODEL:Ljava/lang/String;

    const-string/jumbo v2, "terminal_model"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 920
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    sget-object v1, Lcom/sec/internal/ims/aec/AECNamespace$Build;->TERMINAL_SW_VERSION:Ljava/lang/String;

    const-string/jumbo v2, "terminal_sw_version"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 921
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getEntitlementVersion()Ljava/lang/String;

    move-result-object v1

    const-string v2, "entitlement_version"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 922
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mTelephonyMgr:Landroid/telephony/TelephonyManager;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->getImei(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "terminal_id"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 923
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "vers"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 924
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mAppID:Ljava/lang/String;

    const-string v2, "app"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    const-string v1, "notif_action"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 927
    .local v0, "notif_action":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v3, "root/push-notif-token"

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 928
    .local v2, "notif_token":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 929
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v3, v1, v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 930
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    const-string v3, "notif_token"

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/aec/AECSharedInfo;->addHttpParam(Ljava/lang/String;Ljava/lang/String;)V

    .line 932
    :cond_0
    return-void
.end method

.method public initWorkflow(Ljava/lang/String;Ljava/util/Map;)V
    .locals 3
    .param p1, "imsi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 137
    .local p2, "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iput-object p2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSPSettings:Ljava/util/Map;

    .line 139
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsEntitlementOngoing:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 140
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataOffExempt:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 141
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 142
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsSharedAkaToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 143
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsValidEntitlement:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 145
    new-instance v0, Lcom/sec/internal/ims/aec/util/CalcEapAka;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-direct {v0, v1, p1}, Lcom/sec/internal/ims/aec/util/CalcEapAka;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mCalcEapAka:Lcom/sec/internal/ims/aec/util/CalcEapAka;

    .line 146
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 147
    new-instance v0, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;

    invoke-direct {v0}, Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mFcmListener:Lcom/sec/internal/ims/aec/receiver/fcm/FcmPushMessageListener;

    .line 148
    new-instance v0, Lcom/sec/internal/ims/aec/AECHttpController;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/aec/AECHttpController;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mHttpCtrl:Lcom/sec/internal/ims/aec/AECHttpController;

    .line 149
    new-instance v0, Lcom/sec/internal/ims/aec/util/PowerController;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/PowerController;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPowerController:Lcom/sec/internal/ims/aec/util/PowerController;

    .line 150
    new-instance v0, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/aec/AECPsDataOffExempt;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPsDataOffExempt:Lcom/sec/internal/ims/aec/AECPsDataOffExempt;

    .line 151
    new-instance v0, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;

    invoke-direct {v0}, Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPsDataRoamingExempt:Lcom/sec/internal/ims/aec/AECPsDataRoamingExempt;

    .line 152
    new-instance v0, Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-direct {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    .line 153
    new-instance v0, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    .line 154
    new-instance v0, Lcom/sec/internal/ims/aec/AECParser;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/aec/AECParser;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mParserAdapter:Lcom/sec/internal/ims/aec/AECParser;

    .line 155
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->checkSimSwapped(Ljava/lang/String;)V

    .line 156
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->initializeWorkflow()V

    .line 157
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initWorkflow: initialize done "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 158
    return-void
.end method

.method public isEntitlementOngoing()Z
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsEntitlementOngoing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public isSharedAkaToken()Z
    .locals 1

    .line 344
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsSharedAkaToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public isValidEntitlement()Z
    .locals 1

    .line 354
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsValidEntitlement:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public isWifiConnected()Z
    .locals 7

    .line 745
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 746
    .local v4, "network":Landroid/net/Network;
    iget-object v5, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    invoke-virtual {v5, v4}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    .line 747
    .local v5, "nc":Landroid/net/NetworkCapabilities;
    if-eqz v5, :cond_0

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0xc

    .line 748
    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_0

    const/16 v6, 0x10

    .line 749
    invoke-virtual {v5, v6}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 750
    iget-object v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mConnMgr:Landroid/net/ConnectivityManager;

    invoke-virtual {v6, v4}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v6

    .line 751
    .local v6, "ni":Landroid/net/NetworkInfo;
    if-eqz v6, :cond_0

    .line 752
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWifiConnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 753
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    return v0

    .line 745
    .end local v4    # "network":Landroid/net/Network;
    .end local v5    # "nc":Landroid/net/NetworkCapabilities;
    .end local v6    # "ni":Landroid/net/NetworkInfo;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 758
    :cond_1
    return v2
.end method

.method public openVoWiFiWebSheet(Landroid/os/Message;Landroid/os/Messenger;)V
    .locals 6
    .param p1, "message"    # Landroid/os/Message;
    .param p2, "messenger"    # Landroid/os/Messenger;

    .line 479
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 480
    .local v0, "bundle":Landroid/os/Bundle;
    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v2, "PhoneId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 481
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getServiceFlowURL()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Url"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getServiceFlowUserData()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UserData"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    const-string v1, "Object"

    const-string v2, "VoWiFiWebServiceFlow"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    const-string v1, "Message"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 485
    const-string v1, "Messenger"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 487
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.aecwebapp.action.OPEN_WEB_SERVICE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 488
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {v1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 489
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 492
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->checkConnection()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 493
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 494
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "openVoWiFiWebSheet: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 496
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->showNetworkErrorPopup()V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 500
    :goto_0
    goto :goto_1

    .line 498
    :catch_0
    move-exception v2

    .line 499
    .local v2, "ne":Landroid/content/ActivityNotFoundException;
    iget-object v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ActivityNotFoundException: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/content/ActivityNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 501
    .end local v2    # "ne":Landroid/content/ActivityNotFoundException;
    :goto_1
    return-void
.end method

.method public performEntitlement(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 267
    sget-boolean v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->SHIP_BUILD:Z

    if-nez v0, :cond_0

    .line 268
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 269
    .local v0, "st":[Ljava/lang/StackTraceElement;
    const/4 v1, 0x1

    aget-object v1, v0, v1

    .line 270
    .local v1, "bst":Ljava/lang/StackTraceElement;
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "performEntitlement is called by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 273
    .end local v0    # "st":[Ljava/lang/StackTraceElement;
    .end local v1    # "bst":Ljava/lang/StackTraceElement;
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->isEntitlementOngoing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "performEntitlement: entitlement in progress"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 275
    return-void

    .line 278
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsPsDataRoaming:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getAesPsDataRoaming()Z

    move-result v0

    if-nez v0, :cond_2

    .line 279
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v2, "performEntitlement: not allowed in roaming"

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 280
    return-void

    .line 283
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getHttpResponse()I

    move-result v0

    .line 284
    .local v0, "response":I
    const/16 v1, 0x190

    if-eq v0, v1, :cond_8

    const/16 v1, 0x193

    if-eq v0, v1, :cond_8

    const/16 v1, 0x1f4

    if-ne v0, v1, :cond_3

    goto :goto_2

    .line 292
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->checkConnection()Z

    move-result v1

    const-wide/16 v2, 0x7d0

    if-nez v1, :cond_5

    .line 293
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v5, "performEntitlement: data unavailable"

    invoke-static {v1, v5, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 294
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->checkMobileDataOn()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getAesPsDataOff()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 295
    const/16 v1, 0x3ef

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 297
    :cond_4
    return-void

    .line 300
    :cond_5
    const/16 v1, 0x3e9

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->removeMessages(I)V

    .line 301
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getPushSenderId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPushTokenState:Ljava/lang/String;

    const-string v5, "READY"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 302
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v4, "performEntitlement: retrieve push message token"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 303
    const/16 v2, 0x3ee

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->removeMessages(I)V

    .line 304
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendEmptyMessage(I)Z

    .line 305
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x7530

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    .line 307
    :cond_6
    const-string v4, "ap2003,ap2004,ap2005"

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const-string v5, "appId"

    invoke-virtual {p1, v5, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    iput-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mAppID:Ljava/lang/String;

    .line 309
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 311
    :goto_1
    return-void

    .line 287
    :cond_8
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "performEntitlement: unable to perform with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 288
    const/16 v1, 0x3ea

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-virtual {p0, v1, v2, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->sendMessage(Landroid/os/Message;)Z

    .line 289
    return-void
.end method

.method public pushMsgReceived(Ljava/lang/String;)V
    .locals 4
    .param p1, "msg"    # Ljava/lang/String;

    .line 466
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "pushMsgReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 467
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 468
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v0

    if-gez v0, :cond_0

    .line 469
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setDefaultVersion()V

    .line 471
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 472
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 473
    .local v0, "bundle":Landroid/os/Bundle;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "ap2003,ap2004,ap2005"

    goto :goto_0

    :cond_1
    move-object v1, p1

    :goto_0
    const-string v2, "appId"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 475
    return-void
.end method

.method public pushMsgReceived(Ljava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 431
    .local p1, "msg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "pushMsgReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;I)V

    .line 432
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 434
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getTimeStamp()Ljava/lang/String;

    move-result-object v0

    .line 435
    .local v0, "timeInSharedPref":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    .line 437
    .local v1, "dateInSharedPref":Ljava/util/Date;
    const-string v2, "from"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 438
    .local v2, "from":Ljava/lang/String;
    const-string v3, "app"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 439
    .local v3, "app":Ljava/lang/String;
    const-string/jumbo v4, "timestamp"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 440
    .local v4, "timeInPushMsg":Ljava/lang/String;
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v5

    .line 442
    .local v5, "dateInPushMsg":Ljava/util/Date;
    iget-object v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dateInSharedPref: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget v8, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 443
    iget-object v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dateInPushMsg: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget v8, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 445
    if-eqz v5, :cond_5

    if-nez v2, :cond_0

    goto :goto_1

    .line 447
    :cond_0
    if-eqz v1, :cond_2

    invoke-virtual {v5, v1}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 459
    :cond_1
    invoke-virtual {v1, v5}, Ljava/util/Date;->after(Ljava/util/Date;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 460
    iget-object v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v8, "discard outdated push message"

    invoke-static {v6, v8, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_2

    .line 448
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getPushSenderId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    .line 449
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v6

    if-gez v6, :cond_3

    .line 450
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setDefaultVersion()V

    .line 452
    :cond_3
    const/4 v6, 0x0

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 453
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 454
    .local v6, "bundle":Landroid/os/Bundle;
    const-string v7, "appId"

    invoke-virtual {v6, v7, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 456
    .end local v6    # "bundle":Landroid/os/Bundle;
    goto :goto_2

    .line 457
    :cond_4
    iget-object v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v8, "discard invalid push message"

    invoke-static {v6, v8, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_2

    .line 446
    :cond_5
    :goto_1
    iget-object v6, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string v8, "discard incorrect syntax push message"

    invoke-static {v6, v8, v7}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 462
    :cond_6
    :goto_2
    return-void
.end method

.method public pushTokenNotReady(Ljava/lang/String;)V
    .locals 3
    .param p1, "error"    # Ljava/lang/String;

    .line 387
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "pushTokenNotReady: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 388
    const-string v0, "NOT_READY"

    iput-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPushTokenState:Ljava/lang/String;

    .line 389
    const-string v0, ""

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->pushTokenSave(Ljava/lang/String;)V

    .line 390
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->unRegisterPushMsgListener()V

    .line 391
    return-void
.end method

.method public pushTokenReady(Ljava/lang/String;)V
    .locals 4
    .param p1, "token"    # Ljava/lang/String;

    .line 395
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "pushTokenReady: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->s(Ljava/lang/String;Ljava/lang/String;I)V

    .line 396
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    const-string/jumbo v1, "root/push-notif-token"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->getStringValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 397
    .local v0, "prevToken":Ljava/lang/String;
    const-string v1, "READY"

    iput-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPushTokenState:Ljava/lang/String;

    .line 398
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->pushTokenSave(Ljava/lang/String;)V

    .line 399
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->registerPushMsgListener()V

    .line 400
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->isValidEntitlement()Z

    move-result v1

    if-nez v1, :cond_1

    .line 401
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    const-string/jumbo v3, "pushTokenReady: push token is updated"

    invoke-static {v1, v3, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 402
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 404
    :cond_1
    return-void
.end method

.method public setEntitlementOngoing(Z)V
    .locals 1
    .param p1, "onGoing"    # Z

    .line 339
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsEntitlementOngoing:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 340
    return-void
.end method

.method protected setHttpResponse(I)V
    .locals 3
    .param p1, "response"    # I

    .line 329
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "root/response"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setStringValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    return-void
.end method

.method public setSharedAkaToken(Z)V
    .locals 1
    .param p1, "shared"    # Z

    .line 349
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsSharedAkaToken:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 350
    return-void
.end method

.method public setValidEntitlement(Z)V
    .locals 1
    .param p1, "valid"    # Z

    .line 359
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mIsValidEntitlement:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 360
    return-void
.end method

.method public webSheetResultReceived(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 574
    if-eqz p1, :cond_3

    .line 575
    const-string v0, "Result"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 577
    .local v0, "result":I
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onWebSheetResultReceived: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mPhoneId:I

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 578
    iget-object v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 580
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v2, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 591
    :cond_0
    iput v1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mLastUserAction:I

    .line 592
    goto :goto_0

    .line 582
    :cond_1
    iput v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->mLastUserAction:I

    .line 583
    invoke-virtual {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->getVersion()I

    move-result v2

    if-gez v2, :cond_2

    .line 584
    invoke-direct {p0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setDefaultVersion()V

    .line 586
    :cond_2
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->setValidEntitlement(Z)V

    .line 587
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl;->performEntitlement(Landroid/os/Bundle;)V

    .line 597
    .end local v0    # "result":I
    :cond_3
    :goto_0
    return-void
.end method
