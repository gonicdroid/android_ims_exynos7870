.class public Lcom/sec/internal/ims/config/ConfigModule;
.super Landroid/os/Handler;
.source "ConfigModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;,
        Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;
    }
.end annotation


# static fields
.field private static final AUTOCONF_TAG:Ljava/lang/String; = "Autoconf"

.field private static final ERROR_WORKFLOW_IS_NULL:I = 0x2c4

.field public static final EVENT_AUTOCONFIGURATION_COMPLETE:I = 0xe

.field private static final EVENT_BOOT_COMPLETED:I = 0x18

.field private static final EVENT_DEFAULT_MSG_APP:I = 0x13

.field public static final EVENT_NEW_RCS_CONFIGURATION_NEEDED:I = 0x10

.field private static final EVENT_SIM_READY:I = 0xc

.field private static final EVENT_SIM_REFRESH:I = 0xd

.field private static final EVENT_TELEPHONY_CALL_STATUS_CHANGED:I = 0xf

.field public static final HANDLE_403_ERROR_CLEAR_DB:I = 0x17

.field public static final HANDLE_AUTO_CONFIG_ACS_WITH_SUITABLE_NW:I = 0x12

.field public static final HANDLE_AUTO_CONFIG_CHANGE_OPMODE:I = 0x9

.field public static final HANDLE_AUTO_CONFIG_COMPLETE:I = 0x3

.field public static final HANDLE_AUTO_CONFIG_DUALSIM:I = 0xa

.field public static final HANDLE_AUTO_CONFIG_FORCE:I = 0x1

.field public static final HANDLE_AUTO_CONFIG_FORCE_SMS_PUSH:I = 0x5

.field public static final HANDLE_AUTO_CONFIG_INIT:I = 0x0

.field public static final HANDLE_AUTO_CONFIG_REGISTER_LISTENER:I = 0x6

.field public static final HANDLE_AUTO_CONFIG_RESTART:I = 0x14

.field public static final HANDLE_AUTO_CONFIG_SEND_MSISDN_NUMBER:I = 0x15

.field public static final HANDLE_AUTO_CONFIG_SEND_VERIFICATION_CODE:I = 0x8

.field public static final HANDLE_AUTO_CONFIG_SMS_PUSH:I = 0x16

.field public static final HANDLE_AUTO_CONFIG_START:I = 0x2

.field public static final HANDLE_AUTO_CONFIG_UNREGISTER_LISTENER:I = 0x7

.field public static final HANDLE_EVENT_DDS_CHANGED:I = 0xb

.field private static final HANDLE_EVENT_NETWORK_AVAILABLE:I = 0x19

.field private static final HANDLE_EVENT_NETWORK_LOST:I = 0x1a

.field public static final HANDLE_SHOW_MSIDN_DIALOG:I = 0x11

.field public static final INTENT_ACTION_RCS_AUTOCONFIG_START:Ljava/lang/String; = "com.android.ims.RCS_AUTOCONFIG_START"

.field private static final LOCAL_CONFIG_VERS:I = 0x3b

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MESSAGE_PACKAGE_NAME:Ljava/lang/String; = "com.samsung.android.messaging"

.field public static final MSISDN_FROM_PAU:Ljava/lang/String; = "msisdn_from_pau"

.field public static final RCS_CONFIG_PDN_IMS:I = 0x1

.field public static final RCS_CONFIG_SOURCE_LOCAL_FILE:I = 0x2

.field public static final RCS_CONFIG_SOURCE_LOCAL_FILE_FROM_SDCARD:I = 0x3

.field public static final RCS_CONFIG_SOURCE_LOCAL_SERVER:I = 0x1

.field public static final RCS_CONFIG_SOURCE_REMOTE_SERVER:I = 0x0

.field public static final RECONFIGURE_REQUEST_ACCEPTED:I = 0x1

.field public static final RECONFIGURE_REQUEST_REJECTED:I = 0x0

.field private static final SP_KEY_GLOBAL_GC_ENABLED:Ljava/lang/String; = "globalgcenabled"

.field private static mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;


# instance fields
.field private m403ForbiddenCounter:I

.field private mAcsConfigs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;",
            ">;"
        }
    .end annotation
.end field

.field private mAcsTryReason:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;",
            ">;"
        }
    .end annotation
.end field

.field private mCallState:I

.field private final mContext:Landroid/content/Context;

.field private mDualSimRcsAutoConfig:Z

.field private mImsiList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mIsAcsFirstTryList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mIsRcsEnabled:Z

.field private mIsRcsUpRemoteConfig:Z

.field private mIsReceivedSimReady:Z

.field private mIsReceivedSimRefresh:Z

.field private mListener:Lcom/sec/ims/IAutoConfigurationListener;

.field private mMobileNetwork:Z

.field private mMsisdnList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMsisdnNumber:Ljava/lang/String;

.field private mNeedResetConfig:Z

.field private mNeedRetryOverWifi:Z

.field private mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/net/ConnectivityManager$NetworkCallback;",
            ">;>;"
        }
    .end annotation
.end field

.field private mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/net/Network;",
            ">;>;"
        }
    .end annotation
.end field

.field protected mOldVersion:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mOnCompleteList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingAutoComplete:Z

.field private mPendingAutoConfig:Z

.field private mPendingDeregi:Z

.field private mRcsProfileList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mReadyStartCmdList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mReadyStartForceCmd:Z

.field private mRetryCount:I

.field private mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

.field private mVerificationCode:Ljava/lang/String;

.field private mWifiNetwork:Z

.field private mWorkflowList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/config/interfaces/IWorkflow;",
            ">;"
        }
    .end annotation
.end field

.field private mWorkflowThreadList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/os/HandlerThread;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 99
    const-class v0, Lcom/sec/internal/ims/config/ConfigModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    .line 140
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "Autoconfig"

    const/16 v2, 0x64

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)V
    .locals 10
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "rm"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 184
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 139
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mOldVersion:Ljava/util/Map;

    .line 141
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mOnCompleteList:Ljava/util/Map;

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mListener:Lcom/sec/ims/IAutoConfigurationListener;

    .line 143
    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mVerificationCode:Ljava/lang/String;

    .line 144
    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMsisdnNumber:Ljava/lang/String;

    .line 145
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    .line 146
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowThreadList:Ljava/util/Map;

    .line 147
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    .line 148
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    .line 149
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartForceCmd:Z

    .line 151
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    .line 152
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedResetConfig:Z

    .line 153
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWifiNetwork:Z

    .line 154
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedRetryOverWifi:Z

    .line 156
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoComplete:Z

    .line 157
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingDeregi:Z

    .line 158
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoConfig:Z

    .line 160
    iput v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mCallState:I

    .line 161
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mImsiList:Ljava/util/Map;

    .line 162
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMsisdnList:Ljava/util/Map;

    .line 163
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRcsProfileList:Ljava/util/Map;

    .line 164
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsAcsFirstTryList:Ljava/util/Map;

    .line 166
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsTryReason:Ljava/util/Map;

    .line 167
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsConfigs:Ljava/util/Map;

    .line 168
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mDualSimRcsAutoConfig:Z

    .line 169
    const/4 v3, 0x1

    iput v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRetryCount:I

    .line 170
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimReady:Z

    .line 171
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    .line 172
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    .line 173
    iput v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    .line 185
    iput-object p2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 186
    new-instance v4, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;

    invoke-direct {v4, p0}, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;-><init>(Lcom/sec/internal/ims/config/ConfigModule;)V

    .line 187
    .local v4, "receiver":Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;
    iput-object p3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 188
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 189
    .local v6, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRcsProfileList:Ljava/util/Map;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v9, ""

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsAcsFirstTryList:Ljava/util/Map;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsConfigs:Ljava/util/Map;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    invoke-direct {v9}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;-><init>()V

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 193
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v7

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 195
    :cond_0
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_1

    .line 196
    invoke-virtual {v4}, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->addActionAirplaneMode()V

    .line 198
    :cond_1
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mOldVersion:Ljava/util/Map;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    const/16 v7, 0xd

    invoke-virtual {v6, p0, v7, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRefresh(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 200
    invoke-virtual {v6, p0, v7, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRemoved(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 201
    const/16 v7, 0xc

    invoke-virtual {v6, p0, v7, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 202
    .end local v6    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 203
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/ConfigModule$IntentReceiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 205
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string/jumbo v5, "phone"

    invoke-virtual {v1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/TelephonyManager;

    .line 207
    .local v1, "telePhonyMgr":Landroid/telephony/TelephonyManager;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v5

    if-le v5, v3, :cond_3

    .line 208
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, " Registering for DDS"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    const/16 v3, 0xb

    invoke-static {p0, v3, v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->registerForDDSChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 213
    :cond_3
    new-instance v3, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v5

    invoke-direct {v3, v5, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 214
    new-instance v3, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v5

    invoke-direct {v3, v5, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 215
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v3

    if-ge v0, v3, :cond_4

    .line 216
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v3, v0, v5}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 217
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v3, v0, v5}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 215
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 219
    .end local v0    # "i":I
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v3

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 220
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/config/ConfigModule;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/ConfigModule;

    .line 98
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/ConfigModule;I)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/ConfigModule;
    .param p1, "x1"    # I

    .line 98
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getCurrentRcsConfigVersion(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 98
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/config/ConfigModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/ConfigModule;
    .param p1, "x1"    # Z

    .line 98
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedRetryOverWifi:Z

    return p1
.end method

.method private changedSimInfo(I)Z
    .locals 13
    .param p1, "phoneId"    # I

    .line 1681
    const/4 v0, 0x0

    .line 1682
    .local v0, "retChanged":Z
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 1683
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 1684
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "changedSimInfo: SimManager null"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1685
    return v2

    .line 1689
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 1690
    .local v3, "imsi":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1691
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "changedSimInfo: getImsi null or empty"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1692
    return v2

    .line 1694
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mImsiList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1695
    .local v4, "imsi_saved":Ljava/lang/String;
    invoke-static {v4, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    const-string v6, " ==> "

    if-nez v5, :cond_2

    .line 1696
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "changedSimInfo: imsi is changed, "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/config/ConfigModule;->toLastString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1697
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/config/ConfigModule;->toLastString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1696
    invoke-static {v5, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1698
    move-object v4, v3

    .line 1699
    const/4 v0, 0x1

    .line 1701
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mImsiList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1703
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 1704
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v7

    invoke-static {v7}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    .line 1705
    .local v7, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    instance-of v8, v7, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    if-eqz v8, :cond_3

    .line 1706
    if-eqz v5, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v8, :cond_3

    .line 1707
    sget-object v6, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "changedSimInfo: Non CMCC sim, not suport RCS: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1708
    return v2

    .line 1712
    :cond_3
    iget-object v8, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v8, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v8

    .line 1713
    .local v8, "rcsAs":Ljava/lang/String;
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v9, :cond_5

    const-string v9, "jibe"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v9, :cond_5

    .line 1714
    :cond_4
    const-string/jumbo v9, "sec"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 1716
    :cond_5
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getLine1Number()Ljava/lang/String;

    move-result-object v9

    .line 1717
    .local v9, "msisdn":Ljava/lang/String;
    if-nez v9, :cond_6

    .line 1718
    sget-object v6, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v10, "changedSimInfo: getLine1Number null"

    invoke-static {v6, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1719
    return v2

    .line 1721
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMsisdnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1722
    .local v2, "msisdn_saved":Ljava/lang/String;
    invoke-static {v2, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 1723
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "changedSimInfo: msisdn is changed, "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->toLastString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1724
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/config/ConfigModule;->toLastString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1723
    invoke-static {v10, p1, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1725
    move-object v2, v9

    .line 1726
    const/4 v0, 0x1

    .line 1728
    :cond_7
    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMsisdnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v6, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1731
    .end local v2    # "msisdn_saved":Ljava/lang/String;
    .end local v9    # "msisdn":Ljava/lang/String;
    :cond_8
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "changedSimInfo: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_9

    const-string v9, "changed"

    goto :goto_0

    :cond_9
    const-string v9, "not changed"

    :goto_0
    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, p1, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1732
    return v0
.end method

.method private checkMsisdnSkipCount(I)Z
    .locals 9
    .param p1, "phoneId"    # I

    .line 1957
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1958
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 1960
    .local v1, "rcsAs":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    if-eq v0, v2, :cond_5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_5

    const-string v2, "jibe"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 1964
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    .line 1965
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "mWorkflow is null. return version 0"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1966
    return v3

    .line 1968
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    const-string v4, "info/msisdn/skip_count"

    invoke-interface {v2, v4}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->read(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 1969
    .local v2, "config":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez v2, :cond_2

    .line 1970
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "config is null. return version 0"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1971
    return v3

    .line 1973
    :cond_2
    const/4 v5, 0x0

    .line 1974
    .local v5, "skipcount":I
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1975
    .local v4, "strSkipcount":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1976
    return v3

    .line 1979
    :cond_3
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v5, v6

    .line 1982
    goto :goto_0

    .line 1980
    :catch_0
    move-exception v6

    .line 1981
    .local v6, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v6}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 1983
    .end local v6    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    sget-object v6, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MsisdnSkipCount : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", MobileNetwork : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1985
    const/4 v6, 0x3

    if-ne v5, v6, :cond_4

    iget-boolean v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    if-eqz v6, :cond_4

    const/4 v3, 0x1

    :cond_4
    return v3

    .line 1961
    .end local v2    # "config":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "strSkipcount":Ljava/lang/String;
    .end local v5    # "skipcount":I
    :cond_5
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "no need to check MsisdnSkipCount"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1962
    return v3
.end method

.method private clearWorkFlow(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 1588
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    .line 1589
    .local v0, "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowThreadList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/HandlerThread;

    .line 1590
    .local v1, "workThread":Landroid/os/HandlerThread;
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->IsConfigOngoing()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1591
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "clearWorkFlow started"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1592
    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->stopWorkFlow()V

    .line 1593
    invoke-virtual {v1}, Landroid/os/HandlerThread;->interrupt()V

    .line 1594
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1595
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "clearWorkFlow done"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1597
    :cond_0
    return-void
.end method

.method private clearWorkFlowThread(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 1600
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowThreadList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/HandlerThread;

    .line 1601
    .local v0, "workflowThread":Landroid/os/HandlerThread;
    if-nez v0, :cond_0

    .line 1602
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "clearWorkFlowThread: workflowThread is null"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1603
    return-void

    .line 1605
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "clearWorkFlowThread: started"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1606
    invoke-virtual {v0}, Landroid/os/HandlerThread;->interrupt()V

    .line 1608
    const-wide/16 v1, 0x64

    :try_start_0
    invoke-virtual {v0, v1, v2}, Landroid/os/HandlerThread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1612
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowThreadList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1613
    goto :goto_1

    .line 1612
    :catchall_0
    move-exception v1

    goto :goto_2

    .line 1609
    :catch_0
    move-exception v1

    .line 1610
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v1    # "e":Ljava/lang/InterruptedException;
    goto :goto_0

    .line 1614
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "clearWorkFlowThread: done"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1615
    return-void

    .line 1612
    :goto_2
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowThreadList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    throw v1
.end method

.method private createNetworkListener(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "networkType"    # I

    .line 2358
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createNetworkListener: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2359
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/config/ConfigModule$1;

    invoke-direct {v2, p0, p2, p1}, Lcom/sec/internal/ims/config/ConfigModule$1;-><init>(Lcom/sec/internal/ims/config/ConfigModule;II)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2376
    return-void
.end method

.method private deregisterNetworkCallback(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 2419
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deregisterNetworkCallback"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2420
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 2422
    .local v0, "mConnectivityManager":Landroid/net/ConnectivityManager;
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    .line 2423
    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    .line 2422
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager$NetworkCallback;

    .line 2424
    .local v2, "listener":Landroid/net/ConnectivityManager$NetworkCallback;
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 2425
    .end local v2    # "listener":Landroid/net/ConnectivityManager$NetworkCallback;
    goto :goto_0

    .line 2426
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 2427
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 2428
    return-void
.end method

.method private dumpAutoConfDb(Landroid/net/Uri;)V
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;

    .line 1938
    const-string v0, "Autoconf"

    const/4 v1, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1940
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    .line 1941
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1942
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->getColumnCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 1943
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1942
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1945
    .end local v3    # "i":I
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->getColumnCount()I

    move-result v3

    if-ge v3, v1, :cond_2

    .line 1946
    const-string v3, "  DB is empty"

    invoke-static {v0, v3, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_1

    .line 1938
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 1949
    :cond_1
    const-string v3, "  DB is not available"

    invoke-static {v0, v3, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1951
    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1953
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_3
    goto :goto_4

    .line 1938
    .end local p0    # "this":Lcom/sec/internal/ims/config/ConfigModule;
    .end local p1    # "uri":Landroid/net/Uri;
    :goto_2
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1951
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v4

    if-eqz v2, :cond_4

    :try_start_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v5

    :try_start_5
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/config/ConfigModule;
    .end local p1    # "uri":Landroid/net/Uri;
    :cond_4
    :goto_3
    throw v4
    :try_end_5
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_0

    .end local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local p1    # "uri":Landroid/net/Uri;
    :catch_0
    move-exception v2

    .line 1952
    .local v2, "e":Ljava/lang/SecurityException;
    const-string v3, "  Skip dump auto conf db"

    invoke-static {v0, v3, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1954
    .end local v2    # "e":Ljava/lang/SecurityException;
    :goto_4
    return-void
.end method

.method public static getAcsCustomServerUrl(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 2160
    nop

    .line 2161
    const-string/jumbo v0, "rcs_custom_config_server_url"

    const-string v1, ""

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2160
    return-object v0
.end method

.method public static getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 2155
    nop

    .line 2156
    const-string/jumbo v0, "rcs_application_server"

    const-string v1, ""

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2155
    return-object v0
.end method

.method private getAvailableNetwork(I)Landroid/util/Pair;
    .locals 5
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Pair<",
            "Landroid/net/Network;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2454
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    .line 2455
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWifiNetwork:Z

    .line 2456
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v1, p1, v4}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 2457
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2458
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    .line 2459
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Network;

    .line 2460
    nop

    .line 2459
    invoke-static {v0, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    .line 2463
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2464
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    .line 2465
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Network;

    .line 2466
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 2465
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    .line 2469
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2470
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWifiNetwork:Z

    .line 2471
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Network;

    .line 2472
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 2471
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    .line 2474
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 2475
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCurrentRcsConfigVersion(I)I
    .locals 6
    .param p1, "phoneId"    # I

    .line 1648
    const/4 v0, 0x0

    .line 1649
    .local v0, "version":I
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 1650
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "mWorkflow is null. return version 0"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1651
    return v2

    .line 1653
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    .line 1654
    .local v1, "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    if-nez v1, :cond_1

    .line 1655
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "workflow is null. return version 0"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1656
    return v2

    .line 1658
    :cond_1
    const-string/jumbo v3, "root/vers/version"

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->read(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    .line 1659
    .local v4, "config":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez v4, :cond_2

    .line 1660
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "config is null. return version 0"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1661
    return v2

    .line 1663
    :cond_2
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1665
    .local v2, "strVersion":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v3

    .line 1668
    goto :goto_0

    .line 1666
    :catch_0
    move-exception v3

    .line 1667
    .local v3, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v3}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 1669
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    return v0
.end method

.method private getGlobalGcEnabled(I)Z
    .locals 4
    .param p1, "phoneId"    # I

    .line 2503
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v1, "globalsettings"

    const-string v2, "globalgcenabled"

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getBoolean(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getNetworkType(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 2165
    nop

    .line 2166
    const-string/jumbo v0, "rcs_network_type"

    const-string v1, "ims,internet,wifi"

    invoke-static {p0, p1, v0, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2165
    return-object v0
.end method

.method private handleAutoconfigurationComplete(Lcom/sec/internal/ims/config/interfaces/IWorkflow;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;II)V
    .locals 9
    .param p1, "workflow"    # Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    .param p2, "rtl"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .param p3, "errorCode"    # I
    .param p4, "phoneId"    # I

    .line 1053
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleAutoconfigurationComplete : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p4, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1054
    invoke-static {p4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1055
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    if-eqz p2, :cond_e

    if-eqz p1, :cond_e

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_e

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->UNKNOWN:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    goto/16 :goto_3

    .line 1059
    :cond_0
    invoke-virtual {p0, p4}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    .line 1060
    .local v1, "config":Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;
    if-eqz v1, :cond_d

    .line 1061
    invoke-virtual {p0, p4}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsConfVersion(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1062
    .local v2, "version":Ljava/lang/Integer;
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_c

    .line 1063
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RCS version: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, p4, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1064
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez v5, :cond_1

    .line 1065
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v6, "RCS version is 0!! RCS services will be filtered out."

    invoke-virtual {v5, p4, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1066
    const v5, 0x13000002

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",VER:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ",EC:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1067
    const/16 v5, 0x3db

    if-eq p3, v5, :cond_b

    .line 1070
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->disableRcsByAcs(Z)V

    goto/16 :goto_2

    .line 1072
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, -0x1

    const/4 v7, -0x2

    if-eq v5, v6, :cond_7

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v7, :cond_2

    goto :goto_1

    .line 1091
    :cond_2
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v8, -0x3

    if-ne v5, v8, :cond_3

    .line 1092
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setRcsDormantMode(Z)V

    goto/16 :goto_2

    .line 1093
    :cond_3
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-lez v5, :cond_b

    .line 1094
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->getAcsVersion()I

    move-result v5

    .line 1095
    .local v5, "oldVersion":I
    if-eq v5, v7, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v7

    if-eqz v7, :cond_4

    if-ne v5, v6, :cond_4

    goto :goto_0

    .line 1104
    :cond_4
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v6, :cond_b

    .line 1105
    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, p4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsUserSetting(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    .line 1107
    .local v6, "RcsUserSetting":I
    const/4 v7, 0x2

    if-ne v6, v7, :cond_b

    .line 1111
    sget-object v7, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "SKT only feature - disable RCS failed modify rcs_user_setting to RCS_ENABLED(1)"

    invoke-static {v7, p4, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1112
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v7, v4, p4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    goto :goto_2

    .line 1098
    .end local v6    # "RcsUserSetting":I
    :cond_5
    :goto_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isTriggeredByNrcr()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1100
    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    invoke-static {v6, v7, v8, p4}, Lcom/sec/internal/ims/config/DmConfigHelper;->setImsUserSetting(Landroid/content/Context;Ljava/lang/String;II)V

    .line 1103
    :cond_6
    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v6, v4, p4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    goto :goto_2

    .line 1073
    .end local v5    # "oldVersion":I
    :cond_7
    :goto_1
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "RCS disabled: version "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, p4, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1074
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_8

    .line 1075
    invoke-interface {p1}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->clearToken()V

    .line 1076
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImModule;->NAME:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImModule;

    .line 1077
    .local v5, "imModule":Lcom/sec/internal/ims/im/ImModule;
    if-eqz v5, :cond_8

    .line 1078
    sget-object v6, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "RCS disabled: try deleteChatsForUnsubscribe for SKT"

    invoke-static {v6, p4, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1079
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImModule;->deleteChatsForUnsubscribe()Ljava/util/concurrent/FutureTask;

    .line 1085
    .end local v5    # "imModule":Lcom/sec/internal/ims/im/ImModule;
    :cond_8
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isTriggeredByNrcr()Z

    move-result v5

    if-nez v5, :cond_9

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v5, :cond_a

    .line 1087
    :cond_9
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v7, p4}, Lcom/sec/internal/ims/config/DmConfigHelper;->setImsUserSetting(Landroid/content/Context;Ljava/lang/String;II)V

    .line 1090
    :cond_a
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v5, v3, p4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 1117
    :cond_b
    :goto_2
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsVersion(I)V

    .line 1120
    :cond_c
    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsCompleteStatus(Z)V

    .line 1121
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setForceAcs(Z)V

    .line 1122
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setIsTriggeredByNrcr(Z)V

    .line 1124
    .end local v2    # "version":Ljava/lang/Integer;
    :cond_d
    return-void

    .line 1056
    .end local v1    # "config":Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;
    :cond_e
    :goto_3
    return-void
.end method

.method private init(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1456
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1457
    return-void
.end method

.method private isACSFirstTry(I)Z
    .locals 5
    .param p1, "phoneId"    # I

    .line 1736
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    .line 1737
    .local v0, "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 1738
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isACSFirstTry: workflow is null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1739
    return v1

    .line 1741
    :cond_0
    const-string/jumbo v2, "root/token/token"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->read(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 1742
    .local v3, "config":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez v3, :cond_1

    .line 1743
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isACSFirstTry: config is null"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1744
    return v1

    .line 1746
    :cond_1
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1747
    .local v2, "token":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1748
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isACSFirstTry: token is valid"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1749
    const/4 v1, 0x0

    return v1

    .line 1751
    :cond_2
    return v1
.end method

.method private isGcEnabledChange(I)Z
    .locals 5
    .param p1, "phoneId"    # I

    .line 2486
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "imsswitch"

    invoke-static {p1, v0, v2, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2488
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v2, "isGcEnabledChange"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 2489
    .local v1, "isGcEnabledChange":Z
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isGcEnabledChange: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2490
    return v1
.end method

.method private isMobileDataOn()Z
    .locals 3

    .line 1618
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/ims/extensions/Extensions$Settings$Global;->MOBILE_DATA:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private isRoamingMobileDataOn(I)Z
    .locals 8
    .param p1, "phoneId"    # I

    .line 1623
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1624
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1625
    return v1

    .line 1627
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSubscriptionId()I

    move-result v2

    .line 1628
    .local v2, "subId":I
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v3

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v3

    .line 1629
    .local v3, "isNetworkRoaming":Z
    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 1630
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "is in Home Network"

    invoke-static {v1, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1631
    return v4

    .line 1633
    :cond_1
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    sget v7, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING_UNKNOWN:I

    .line 1634
    invoke-virtual {v5, v6, v7, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getbySubId(Landroid/content/Context;II)I

    move-result v5

    sget v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->ROAMING_DATA_ENABLED:I

    if-eq v5, v6, :cond_2

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    sget v7, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING_UNKNOWN:I

    .line 1635
    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v5

    sget v6, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->ROAMING_DATA_ENABLED:I

    if-ne v5, v6, :cond_3

    :cond_2
    move v1, v4

    .line 1638
    .local v1, "isDataRoamingOn":Z
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Roaming && isDataRoamingOn = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1639
    return v1
.end method

.method private isWifiSwitchOn()Z
    .locals 2

    .line 1643
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 1644
    .local v0, "wifiManager":Landroid/net/wifi/WifiManager;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private onBootCompleted()V
    .locals 4

    .line 2311
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    .line 2312
    .local v0, "phoneCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 2313
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    .line 2314
    .local v2, "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    if-eqz v2, :cond_0

    .line 2315
    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->onBootCompleted()V

    .line 2312
    .end local v2    # "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2318
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method private onSimReady(I)V
    .locals 13
    .param p1, "phoneId"    # I

    .line 1516
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSimReady:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1518
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->registerNetworkCallback(I)V

    .line 1519
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->changedSimInfo(I)Z

    move-result v0

    .line 1520
    .local v0, "isChanged":Z
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v1

    .line 1521
    .local v1, "isRcsAvailable":Z
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    .line 1522
    .local v2, "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 1523
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    goto :goto_0

    :cond_0
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->UNKNOWN:Lcom/sec/internal/ims/util/Mno;

    .line 1524
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    const v5, 0x13000008

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",RCSE:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ",SIM:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1525
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isRcsEnabled: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " isChanged: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, p1, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1527
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsUpRemoteConfig(I)Z

    move-result v5

    iput-boolean v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    .line 1528
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mIsReceivedSimRefresh: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1529
    const/4 v5, 0x1

    const/4 v6, -0x1

    if-nez v2, :cond_1

    iget-boolean v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    if-eqz v7, :cond_1

    if-eqz v1, :cond_1

    iget-boolean v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    if-eqz v7, :cond_1

    .line 1530
    sget-object v7, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "sim info is refreshed and reset acsSettings"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1531
    const v7, 0x13000013

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ",SIMINFO:REF,RACS"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1533
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string/jumbo v8, "rcs_default_enabled"

    invoke-static {v7, p1, v8, v6}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v6

    .line 1535
    .local v6, "rcsDefaultEnabled":I
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v7, v6, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 1536
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 1537
    iput-boolean v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimReady:Z

    .line 1538
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->clearWorkFlowThread(I)V

    .line 1539
    .end local v6    # "rcsDefaultEnabled":I
    goto/16 :goto_3

    .line 1540
    :cond_1
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    .line 1541
    iput-boolean v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimReady:Z

    .line 1542
    if-eqz v0, :cond_2

    .line 1543
    sget-object v8, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->SIM_SWAP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {p0, p1, v8}, Lcom/sec/internal/ims/config/ConfigModule;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 1544
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 1545
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "changed sim info, reset to MSISDN_FROM_PAU"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1546
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->resetMsisdnFromPau(I)V

    .line 1550
    :cond_2
    const/4 v8, 0x0

    if-nez v2, :cond_4

    .line 1551
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v5

    if-eqz v5, :cond_9

    :cond_3
    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v5

    if-nez v5, :cond_9

    .line 1552
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v6, "init workflow"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1553
    const v5, 0x13000014

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ",WF:INIT"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1554
    invoke-virtual {p0, v7, p1, v7, v8}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_3

    .line 1556
    :cond_4
    if-eqz v0, :cond_9

    if-eqz v1, :cond_9

    .line 1557
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v10, "reinit workflow"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1558
    const v9, 0x13000015

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ",WF:REINIT"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1559
    iget-object v9, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v9, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v9

    .line 1561
    .local v9, "rcsAs":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v10, :cond_7

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v10, :cond_7

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v10, :cond_7

    const-string v10, "jibe"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_1

    .line 1566
    :cond_5
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v10, :cond_6

    .line 1567
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v5

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsCompleteStatus(Z)V

    goto :goto_2

    .line 1568
    :cond_6
    iget-boolean v10, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    if-eqz v10, :cond_8

    .line 1569
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v11, "sim info is changed and reset acsSettings"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1570
    const v10, 0x13000016

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ",SIMINFO:CHA,RACS"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1571
    iget-object v10, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v10, v6, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 1573
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 1574
    iput-boolean v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    .line 1575
    iput-boolean v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimReady:Z

    goto :goto_2

    .line 1562
    :cond_7
    :goto_1
    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->clearAutoConfigStorage()V

    .line 1563
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v10, "setting for starting auto config by Message app is clear"

    invoke-static {v5, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1564
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v5, v6, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 1577
    :cond_8
    :goto_2
    invoke-interface {v2}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->cleanup()V

    .line 1578
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-interface {v5, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1579
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1580
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->clearWorkFlowThread(I)V

    .line 1581
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v6, "clear WorkFlow/WorkFlowThread and send init msg"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1582
    invoke-virtual {p0, v7, p1, v7, v8}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1585
    .end local v9    # "rcsAs":Ljava/lang/String;
    :cond_9
    :goto_3
    return-void
.end method

.method private processConnectionChange(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 2431
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAvailableNetwork(I)Landroid/util/Pair;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2432
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "No Available network"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2433
    return-void

    .line 2436
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2437
    return-void

    .line 2440
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->checkMsisdnSkipCount(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2441
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "network is ready for phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2442
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsUpRemoteConfig(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 2443
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "resend HANDLE_AUTO_CONFIG_RESTART"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2444
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v3, 0x14

    invoke-virtual {p0, v3, v0}, Lcom/sec/internal/ims/config/ConfigModule;->removeMessages(ILjava/lang/Object;)V

    .line 2445
    invoke-virtual {p0, v3, p1, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 2447
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "resend HANDLE_AUTO_CONFIG_START"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2448
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 2451
    :cond_4
    :goto_0
    return-void
.end method

.method private rcsProfileInit(I)Z
    .locals 7
    .param p1, "phoneId"    # I

    .line 1380
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1381
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_0

    .line 1386
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsConfVersion(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1387
    .local v2, "ConfigDBVer":Ljava/lang/Integer;
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "rcsProfileInit: ConfigDBVer = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1388
    if-eqz v2, :cond_1

    .line 1389
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsVersion(I)V

    .line 1392
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMnoName()Ljava/lang/String;

    move-result-object v3

    .line 1393
    .local v3, "mnoName":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v4

    if-nez v4, :cond_2

    .line 1394
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v5, "rcsProfileInit: mnoName is not valid"

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1395
    const v4, 0x13000011

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",INVMNO"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1396
    return v1

    .line 1399
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v1, v3, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileLoaderInternalWithFeature(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1401
    .local v1, "rcsProfile":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRcsProfileList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1402
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Autoconfig init: mnoName = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", rcsProfile = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, p1, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1404
    const/high16 v4, 0x13000000

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1405
    const/4 v4, 0x1

    return v4

    .line 1382
    .end local v1    # "rcsProfile":Ljava/lang/String;
    .end local v2    # "ConfigDBVer":Ljava/lang/Integer;
    .end local v3    # "mnoName":Ljava/lang/String;
    :cond_3
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v3, "rcsProfileInit: no SIM loaded"

    invoke-virtual {v2, p1, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1383
    const v2, 0x13000010

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",NOSL"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1384
    return v1
.end method

.method private registerNetworkCallback(I)V
    .locals 16
    .param p1, "phoneId"    # I

    .line 2379
    move-object/from16 v0, p0

    move/from16 v1, p1

    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "registerNetworkCallback"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2380
    iget-object v2, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getNetworkType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 2381
    .local v2, "rcsNetworkType":Ljava/lang/String;
    iget-object v3, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v4, "connectivity"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 2383
    .local v3, "mConnectivityManager":Landroid/net/ConnectivityManager;
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v4

    .line 2384
    .local v4, "subId":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_0

    .line 2385
    return-void

    .line 2387
    :cond_0
    const-string v6, ","

    invoke-virtual {v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v7, :cond_a

    aget-object v10, v6, v9

    .line 2388
    .local v10, "networkType":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1

    goto/16 :goto_4

    .line 2389
    :cond_1
    const/4 v11, 0x0

    .line 2390
    .local v11, "networkTypeCode":I
    new-instance v12, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v12}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 2391
    .local v12, "builder":Landroid/net/NetworkRequest$Builder;
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v13

    const v14, 0x197cf

    const/4 v15, 0x2

    const/4 v5, 0x1

    if-eq v13, v14, :cond_5

    const v14, 0x37af15

    if-eq v13, v14, :cond_4

    const v14, 0x21ffc741

    if-eq v13, v14, :cond_3

    :cond_2
    goto :goto_1

    :cond_3
    const-string v13, "internet"

    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    move v13, v8

    goto :goto_2

    :cond_4
    const-string/jumbo v13, "wifi"

    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    move v13, v5

    goto :goto_2

    :cond_5
    const-string v13, "ims"

    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    move v13, v15

    goto :goto_2

    :goto_1
    const/4 v13, -0x1

    :goto_2
    const/16 v14, 0xc

    if-eqz v13, :cond_8

    if-eq v13, v5, :cond_7

    if-eq v13, v15, :cond_6

    goto :goto_3

    .line 2404
    :cond_6
    const/4 v11, 0x2

    .line 2405
    invoke-virtual {v12, v8}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    const/4 v13, 0x4

    .line 2406
    invoke-virtual {v5, v13}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    .line 2407
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Ljava/lang/String;)Landroid/net/NetworkRequest$Builder;

    goto :goto_3

    .line 2399
    :cond_7
    const/4 v11, 0x3

    .line 2400
    invoke-virtual {v12, v5}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    .line 2401
    invoke-virtual {v5, v14}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    .line 2402
    goto :goto_3

    .line 2393
    :cond_8
    const/4 v11, 0x1

    .line 2394
    invoke-virtual {v12, v8}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    .line 2395
    invoke-virtual {v5, v14}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v5

    .line 2396
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/net/NetworkRequest$Builder;->setNetworkSpecifier(Ljava/lang/String;)Landroid/net/NetworkRequest$Builder;

    .line 2397
    nop

    .line 2410
    :goto_3
    iget-object v5, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    .line 2411
    invoke-direct {v0, v1, v11}, Lcom/sec/internal/ims/config/ConfigModule;->createNetworkListener(II)V

    .line 2412
    invoke-virtual {v12}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v5

    iget-object v13, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkListeners:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 2413
    invoke-virtual {v13, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/HashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/net/ConnectivityManager$NetworkCallback;

    .line 2412
    invoke-virtual {v3, v5, v13}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 2387
    .end local v10    # "networkType":Ljava/lang/String;
    .end local v11    # "networkTypeCode":I
    .end local v12    # "builder":Landroid/net/NetworkRequest$Builder;
    :cond_9
    :goto_4
    add-int/lit8 v9, v9, 0x1

    const/4 v5, -0x1

    goto/16 :goto_0

    .line 2416
    :cond_a
    return-void
.end method

.method private resetMsisdnFromPau(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 2337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "RES_SP_PAU"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13000018

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2338
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v1, "reset to MSISDN_FROM_PAU"

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 2339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IMSI_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getImsiFromPhoneId(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2340
    .local v0, "imsi":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v2, "msisdn_from_pau"

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Lcom/sec/internal/ims/config/ImsUtil;->setSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2341
    return-void
.end method

.method private sendRCSAInfoToHQM(III)Z
    .locals 4
    .param p1, "acsVersion"    # I
    .param p2, "errorCode"    # I
    .param p3, "phoneId"    # I

    .line 1787
    if-gez p3, :cond_0

    .line 1788
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendRCSAInfoToHQM : phoneId is invaild "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1789
    const/4 p3, 0x0

    .line 1792
    :cond_0
    const/16 v0, 0xc8

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 1793
    .local v0, "isPass":Z
    :goto_0
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1794
    .local v3, "rcsmKeys":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v0, :cond_2

    move v1, v2

    :cond_2
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ARST"

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1795
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AVER"

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1796
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ERRC"

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1797
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsProfile(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "PROF"

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1798
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsTryReason(I)Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->ordinal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ATRE"

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1799
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/config/ConfigModule;->resetAcsTryReason(I)V

    .line 1801
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v2, "RCSA"

    invoke-static {v1, v2, p3, v3}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->sendRCSInfoToHQM(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;)Z

    move-result v1

    return v1
.end method

.method private setIsGcEnabledChange(ZI)V
    .locals 3
    .param p1, "isGcEnabledChange"    # Z
    .param p2, "phoneId"    # I

    .line 2494
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setIsGcEnabledChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 2495
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "imsswitch"

    invoke-static {p2, v0, v2, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2497
    .local v0, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 2498
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "isGcEnabledChange"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 2499
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2500
    return-void
.end method

.method private setStateforTriggeringACS(I)V
    .locals 7
    .param p1, "phoneId"    # I

    .line 742
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setStateforTriggeringACS:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 743
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 744
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v1

    .line 746
    .local v1, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-eqz v0, :cond_4

    if-nez v1, :cond_0

    goto :goto_1

    .line 750
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 751
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->hasNoSim()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsAvailable(I)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isAcsCompleted()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-nez v3, :cond_3

    .line 752
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 753
    .local v4, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/ConfigModule;->isWaitAutoconfig(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 754
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v5, v6, :cond_1

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v5, v6, :cond_2

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CLARO_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CLARO_COLOMBIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CLARO_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TIM_BRAZIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v5, :cond_2

    .line 756
    :cond_1
    sget-object v5, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v6, "RegisterTask setState: CONFIGURING"

    invoke-virtual {v5, p1, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 757
    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 760
    .end local v4    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_2
    goto :goto_0

    .line 762
    :cond_3
    return-void

    .line 747
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_4
    :goto_1
    return-void
.end method

.method private startAutoConfigDualsim(ILandroid/os/Message;)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "onComplete"    # Landroid/os/Message;

    .line 1142
    const/16 v0, 0xa

    invoke-direct {p0, v0, p2, p1}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    .line 1143
    return-void
.end method

.method private startConfig(ILandroid/os/Message;I)V
    .locals 6
    .param p1, "cmd"    # I
    .param p2, "onComplete"    # Landroid/os/Message;
    .param p3, "phoneId"    # I

    .line 1460
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/config/ConfigModule;->init(I)V

    .line 1462
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startConfig: cmd: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1463
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/16 v0, 0x15

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 1510
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown cmd"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 1505
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mIsRcsEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1506
    invoke-virtual {p0, p1, p3, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1507
    goto/16 :goto_1

    .line 1495
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mVerificationCode: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mVerificationCode:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1496
    invoke-virtual {p0, p1, p3, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1497
    goto/16 :goto_1

    .line 1490
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mListener: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mListener:Lcom/sec/ims/IAutoConfigurationListener;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1491
    invoke-virtual {p0, p1, p3, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1492
    goto/16 :goto_1

    .line 1500
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "send msisdn number msg"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1501
    invoke-virtual {p0, p1, p3, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1502
    goto/16 :goto_1

    .line 1467
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v0, p3}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 1468
    .local v0, "rcsAs":Ljava/lang/String;
    invoke-static {p3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 1470
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v4, :cond_2

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v4, :cond_2

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CLARO_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v4, :cond_2

    const-string v4, "jibe"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string/jumbo v4, "sec"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1471
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1472
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "sendBroadcast com.android.ims.RCS_AUTOCONFIG_START"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1473
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    .line 1474
    .local v4, "intent":Landroid/content/Intent;
    const-string v5, "com.android.ims.RCS_AUTOCONFIG_START"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1475
    const-string v5, "com.samsung.android.messaging"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1476
    const/high16 v5, 0x10000000

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1477
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v5, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 1481
    .end local v0    # "rcsAs":Ljava/lang/String;
    .end local v3    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v4    # "intent":Landroid/content/Intent;
    :cond_3
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onComplete: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/os/Message;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_4
    const-string v4, "null"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1482
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Autoconfig start: cmd: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p3, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1483
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mOnCompleteList:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1484
    invoke-virtual {p0, p1, p3, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1485
    nop

    .line 1513
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private toLastString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "orgStr"    # Ljava/lang/String;

    .line 1673
    const/4 v0, 0x2

    .line 1674
    .local v0, "LIMIT_LENGTH":I
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_0

    .line 1675
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1677
    :cond_0
    const-string v1, ""

    return-object v1
.end method

.method private tryAutoConfig(Lcom/sec/internal/ims/config/interfaces/IWorkflow;I)V
    .locals 4
    .param p1, "workflow"    # Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    .param p2, "phoneId"    # I

    .line 1409
    if-nez p1, :cond_0

    .line 1410
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "tryAutoConfig: workflow is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1411
    return-void

    .line 1414
    :cond_0
    const v0, 0x13000007

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",FORCE:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartForceCmd:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",RST:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedResetConfig:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1416
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAvailableNetwork(I)Landroid/util/Pair;

    move-result-object v0

    .line 1417
    .local v0, "networkPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/net/Network;Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1418
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Landroid/net/Network;

    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {p1, v2, v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->setNetwork(Landroid/net/Network;I)V

    goto :goto_0

    .line 1420
    :cond_1
    const/4 v2, 0x0

    invoke-interface {p1, v2, v1}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->setNetwork(Landroid/net/Network;I)V

    .line 1423
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    if-eq v2, p2, :cond_2

    .line 1424
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "tryAutoConfig: getDefaultPhoneId() != phoneId ->mMobileNetwork = false"

    invoke-static {v2, p2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1425
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    .line 1428
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/ConfigModule;->isDualSimRcsAutoConfig()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1429
    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    invoke-interface {p1, v2}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->startAutoConfigDualsim(Z)V

    .line 1430
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->setDualSimRcsAutoConfig(Z)V

    goto :goto_2

    .line 1432
    :cond_3
    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartForceCmd:Z

    if-eqz v2, :cond_5

    .line 1433
    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedResetConfig:Z

    if-eqz v2, :cond_4

    .line 1434
    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    invoke-interface {p1, v2}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->forceAutoConfigNeedResetConfig(Z)V

    .line 1435
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedResetConfig:Z

    goto :goto_1

    .line 1437
    :cond_4
    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    invoke-interface {p1, v2}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->forceAutoConfig(Z)V

    .line 1439
    :goto_1
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartForceCmd:Z

    goto :goto_2

    .line 1441
    :cond_5
    invoke-static {p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    .line 1442
    .local v2, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->changedSimInfo(I)Z

    move-result v3

    if-eqz v3, :cond_6

    instance-of v3, v2, Lcom/sec/internal/ims/im/strategy/CmccStrategy;

    if-eqz v3, :cond_6

    .line 1443
    iget-boolean v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    invoke-interface {p1, v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->forceAutoConfig(Z)V

    goto :goto_2

    .line 1445
    :cond_6
    iget-boolean v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    invoke-interface {p1, v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->startAutoConfig(Z)V

    .line 1450
    .end local v2    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :goto_2
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_7

    .line 1451
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1453
    :cond_7
    return-void
.end method


# virtual methods
.method public changeOpMode(ZII)V
    .locals 5
    .param p1, "isRcsEnabled"    # Z
    .param p2, "phoneId"    # I
    .param p3, "tcPopupUserAccept"    # I

    .line 1166
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    .line 1167
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeOpMode: mIsRcsEnabled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",RCSE:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13000004

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1170
    const/4 v0, 0x0

    const/16 v1, 0x9

    invoke-direct {p0, v1, v0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    .line 1171
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsProfile(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 1172
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 1173
    if-nez p1, :cond_0

    .line 1174
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "force autoconfig for supporting up profile"

    invoke-static {v1, p2, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1175
    invoke-virtual {p0, v2, v0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfig(ZLandroid/os/Message;I)V

    .line 1178
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "tcPopupUserAccept: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1179
    if-nez p3, :cond_1

    if-eqz p1, :cond_1

    .line 1180
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 1181
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "force autoconfig in case tcPopupUserAccept is zero"

    invoke-static {v1, p2, v3}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 1182
    invoke-virtual {p0, v2, v0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfig(ZLandroid/os/Message;I)V

    .line 1184
    :cond_1
    return-void
.end method

.method public checkSupportSimMobilityForRcsEur(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 2137
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v0

    .line 2139
    .local v0, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2140
    return v1

    .line 2143
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 2145
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2146
    .local v4, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEurNonRjil(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 2147
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "checkSupportSimMobilityForRcsEur : is not support sim mobility for RCS"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2148
    const/4 v1, 0x0

    return v1

    .line 2150
    .end local v4    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    goto :goto_0

    .line 2151
    :cond_2
    return v1
.end method

.method public deleteConfiguration(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 976
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    .line 977
    .local v0, "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    if-eqz v0, :cond_0

    .line 978
    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->clearAutoConfigStorage()V

    .line 980
    :cond_0
    return-void
.end method

.method public dump()V
    .locals 4

    .line 1911
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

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

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 1912
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 1913
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Autoconfig History:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 1914
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 1915
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1916
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v1, "Dump of configuration db:"

    const/4 v2, 0x1

    const-string v3, "Autoconf"

    if-eqz v0, :cond_1

    .line 1917
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManager;->isMultiSimSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1919
    const-string v0, "Dump of configuration db for simslot0:"

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1920
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract;->AUTO_CONFIGURATION_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "*#simslot0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->dumpAutoConfDb(Landroid/net/Uri;)V

    .line 1922
    const-string v0, "Dump of configuration db for simslot1:"

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1923
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract;->AUTO_CONFIGURATION_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "*#simslot1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->dumpAutoConfDb(Landroid/net/Uri;)V

    goto :goto_0

    .line 1926
    :cond_0
    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1927
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/ConfigContract;->AUTO_CONFIGURATION_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "*"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->dumpAutoConfDb(Landroid/net/Uri;)V

    goto :goto_0

    .line 1930
    :cond_1
    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1931
    const-string v0, "  mContext is null!"

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1934
    :cond_2
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 1935
    return-void
.end method

.method public getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;
    .locals 2
    .param p1, "phoneId"    # I

    .line 886
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsConfigs:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    return-object v0
.end method

.method public getAcsTryReason(I)Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;
    .locals 3
    .param p1, "phoneId"    # I

    .line 1766
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsTryReason:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 1767
    .local v0, "rsn":Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;
    if-nez v0, :cond_0

    .line 1768
    sget-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 1769
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsTryReason:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1771
    :cond_0
    return-object v0
.end method

.method public getAvailableNetworkForNetworkType(II)Landroid/net/Network;
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "networkType"    # I

    .line 2480
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2481
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Network;

    return-object v0

    .line 2483
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRcsConfVersion(I)Ljava/lang/Integer;
    .locals 3
    .param p1, "phoneId"    # I

    .line 1375
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 1376
    const-string/jumbo v1, "version"

    invoke-static {v1, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1375
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getRcsConfigMark(I)Ljava/lang/String;
    .locals 7
    .param p1, "phoneId"    # I

    .line 1191
    const-string v0, ""

    .line 1192
    .local v0, "rcsConfigMark":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 1193
    .local v1, "mnoName":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->UNKNOWN:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_0

    .line 1194
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getRcsConfigMark: no SIM loaded"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1195
    return-object v0

    .line 1197
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 1198
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p1}, Lcom/sec/internal/ims/settings/ImsProfileLoaderInternal;->getProfileListWithMnoName(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v2

    .line 1199
    .local v2, "profiles":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1200
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/settings/ImsProfile;

    .line 1201
    .local v4, "p":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getRcsConfigMark()Ljava/lang/String;

    move-result-object v0

    .line 1202
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getEnableStatus()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_1

    .line 1203
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1204
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getRcsConfigMark: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1205
    goto :goto_1

    .line 1207
    .end local v4    # "p":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    goto :goto_0

    .line 1209
    :cond_2
    :goto_1
    return-object v0
.end method

.method public getRcsProfile(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 1187
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRcsProfileList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 19
    .param p1, "msg"    # Landroid/os/Message;

    .line 224
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 227
    iget v2, v1, Landroid/os/Message;->arg1:I

    .line 228
    .local v2, "phoneId":I
    iget v3, v1, Landroid/os/Message;->what:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    iget v3, v1, Landroid/os/Message;->what:I

    const/16 v5, 0x12

    if-ne v3, v5, :cond_1

    .line 229
    :cond_0
    iget-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 232
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    .line 233
    .local v3, "workflow":Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 234
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {v2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    .line 235
    .local v6, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    iget-object v7, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v7, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getNetworkType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    .line 236
    .local v7, "rcsNetworkType":Ljava/lang/String;
    iget-object v8, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v8, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v8

    .line 237
    .local v8, "rcsAs":Ljava/lang/String;
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsUpRemoteConfig(I)Z

    move-result v9

    iput-boolean v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    .line 239
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "message: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v1, Landroid/os/Message;->what:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v2, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 241
    iget v9, v1, Landroid/os/Message;->what:I

    const/16 v10, 0x320

    const-string/jumbo v11, "phoneId"

    const-string v12, "lastError"

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/4 v13, 0x0

    packed-switch v9, :pswitch_data_0

    .line 737
    :pswitch_0
    move-object/from16 v18, v8

    .end local v8    # "rcsAs":Ljava/lang/String;
    .local v18, "rcsAs":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "unknown message"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_13

    .line 727
    .end local v18    # "rcsAs":Ljava/lang/String;
    .restart local v8    # "rcsAs":Ljava/lang/String;
    :pswitch_1
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    iget v9, v1, Landroid/os/Message;->arg2:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 728
    if-eqz v6, :cond_2

    const-string v4, "dual_simhandling"

    invoke-interface {v6, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 730
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Clear workflow"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->clearWorkFlow(I)V

    .line 733
    :cond_2
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->processConnectionChange(I)V

    .line 734
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 722
    :pswitch_2
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    iget v9, v1, Landroid/os/Message;->arg2:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v10, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v10, Landroid/net/Network;

    invoke-virtual {v4, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->processConnectionChange(I)V

    .line 724
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 711
    :pswitch_3
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/config/ConfigModule;->onBootCompleted()V

    .line 712
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 715
    :pswitch_4
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "clearAutoConfigStorage"

    invoke-static {v4, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 716
    if-eqz v3, :cond_3

    .line 717
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->clearAutoConfigStorage()V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 716
    :cond_3
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 545
    :pswitch_5
    if-eqz v3, :cond_4

    .line 546
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mMsisdnNumber:Ljava/lang/String;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->sendMsisdnNumber(Ljava/lang/String;)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 548
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "sendMsisdnNumber is failed"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 391
    :pswitch_6
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v10, "HANDLE_AUTO_CONFIG_RESTART:"

    invoke-static {v9, v2, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 392
    if-nez v3, :cond_5

    .line 393
    const/4 v9, 0x0

    .line 394
    .local v9, "version":I
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v11, "workflow is null. skip autoconfig"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    nop

    .line 396
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 395
    invoke-virtual {v0, v4, v9, v9, v10}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 397
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 400
    .end local v9    # "version":I
    :cond_5
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ReadyNetwork: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", Start command: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    .line 401
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 400
    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 403
    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/config/ConfigModule;->tryAutoConfig(Lcom/sec/internal/ims/config/interfaces/IWorkflow;I)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 402
    :cond_6
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 704
    :pswitch_7
    if-eqz v3, :cond_7

    .line 705
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->onDefaultSmsPackageChanged()V

    .line 707
    :cond_7
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->notifyDefaultSmsChanged(I)V

    .line 708
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 409
    :pswitch_8
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "HANDLE_AUTO_CONFIG_ACS_WITH_SUITABLE_NW retrigger ACS with best network"

    invoke-static {v4, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 410
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 693
    :pswitch_9
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->init(I)V

    .line 695
    if-eqz v3, :cond_8

    .line 696
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->handleMSISDNDialog()V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 698
    :cond_8
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "workflow is null, failed show MSISDN dialog"

    invoke-static {v4, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 658
    :pswitch_a
    iget v2, v1, Landroid/os/Message;->arg1:I

    .line 659
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 661
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v4

    .line 662
    .local v4, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isRcsDormantMode()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 663
    iget-object v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 664
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f060034

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 663
    invoke-static {v9, v10, v15}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v9

    .line 666
    invoke-virtual {v9}, Landroid/widget/Toast;->show()V

    .line 668
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->setStateforTriggeringACS(I)V

    .line 669
    invoke-virtual {v0, v15, v2, v4}, Lcom/sec/internal/ims/config/ConfigModule;->triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    goto/16 :goto_2

    .line 671
    :cond_9
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 672
    .local v9, "isRcsSupportChatbotService":Ljava/lang/Boolean;
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getProfiles()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/ims/settings/ImsProfile;

    .line 673
    .local v11, "profile":Lcom/sec/ims/settings/ImsProfile;
    const-string v12, "chatbot-communication"

    invoke-virtual {v11, v12}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v12

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 674
    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    if-eqz v12, :cond_a

    .line 675
    goto :goto_1

    .line 677
    .end local v11    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_a
    goto :goto_0

    .line 678
    :cond_b
    :goto_1
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v10

    if-nez v10, :cond_c

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v10

    if-nez v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_PARAGUAY:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->PERSONAL_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_GUATEMALA:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_PANAMA:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_COSTARICA:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_HONDURAS:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_ELSALVADOR:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_NICARAGUA:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_DOMINICAN:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_URUGUAY:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v10, :cond_c

    .line 684
    const-string v10, "jibe"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_d

    .line 685
    :cond_c
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->setStateforTriggeringACS(I)V

    .line 686
    invoke-virtual {v0, v15, v2, v4}, Lcom/sec/internal/ims/config/ConfigModule;->triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    .line 689
    .end local v9    # "isRcsSupportChatbotService":Ljava/lang/Boolean;
    :cond_d
    nop

    .line 739
    .end local v4    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :goto_2
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 654
    :pswitch_b
    iget v4, v1, Landroid/os/Message;->arg1:I

    iget v9, v1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, v4, v9}, Lcom/sec/internal/ims/config/ConfigModule;->onTelephonyCallStatusChanged(II)V

    .line 655
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 605
    :pswitch_c
    const/4 v4, -0x1

    .line 606
    .local v4, "lastErrorCode":I
    iget-object v9, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v9, :cond_e

    .line 607
    iget-object v9, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v9, Landroid/os/Bundle;

    invoke-virtual {v9, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 608
    iget-object v9, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v9, Landroid/os/Bundle;

    invoke-virtual {v9, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_3

    .line 610
    :cond_e
    const/4 v2, 0x0

    .line 612
    :goto_3
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v11, "EVENT_AUTOCONFIGURATION_COMPLETE:"

    invoke-static {v9, v2, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 613
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v9

    if-nez v9, :cond_f

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v9, :cond_f

    iget v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mCallState:I

    if-eqz v9, :cond_f

    .line 615
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v10, "Pending Autoconfig comlete event on active call"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    iput-boolean v15, v0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoComplete:Z

    .line 617
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v9

    invoke-virtual {v9, v4}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsLastError(I)V

    goto :goto_2

    .line 619
    :cond_f
    iget-object v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v9

    .line 620
    .local v9, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    iget-object v11, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v11, v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v11

    if-eqz v11, :cond_12

    .line 621
    invoke-virtual {v0, v4, v2, v9}, Lcom/sec/internal/ims/config/ConfigModule;->setStateforACSComplete(IILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)V

    .line 622
    iget-object v11, v0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    invoke-direct {v0, v11, v9, v4, v2}, Lcom/sec/internal/ims/config/ConfigModule;->handleAutoconfigurationComplete(Lcom/sec/internal/ims/config/interfaces/IWorkflow;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;II)V

    .line 624
    sget-object v11, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v11, :cond_15

    .line 625
    sget-object v11, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "mNeedRetryOverWifi = "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v14, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedRetryOverWifi:Z

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, ", mWifiNetwork = "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v14, v0, Lcom/sec/internal/ims/config/ConfigModule;->mWifiNetwork:Z

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, ", lastErrorCode = "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    iget-boolean v11, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedRetryOverWifi:Z

    if-eqz v11, :cond_15

    .line 628
    if-eqz v4, :cond_11

    if-eq v4, v10, :cond_11

    const/16 v10, 0x321

    if-eq v4, v10, :cond_11

    const/16 v10, 0x322

    if-eq v4, v10, :cond_11

    const/16 v10, 0x323

    if-eq v4, v10, :cond_11

    const/16 v10, 0x324

    if-eq v4, v10, :cond_11

    const/16 v10, 0x325

    if-ne v4, v10, :cond_10

    goto :goto_4

    .line 636
    :cond_10
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v11, "clear mNeedRetryOverWifi to false"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    iput-boolean v13, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedRetryOverWifi:Z

    goto :goto_6

    .line 631
    :cond_11
    :goto_4
    iget-boolean v10, v0, Lcom/sec/internal/ims/config/ConfigModule;->mWifiNetwork:Z

    if-eqz v10, :cond_15

    .line 632
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v11, "reset AcsSettings for KT over Wifi"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    goto :goto_6

    .line 642
    :cond_12
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 643
    .local v11, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v12

    sget-object v13, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v12, v13, :cond_13

    .line 644
    sget-object v12, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 646
    .end local v11    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_13
    goto :goto_5

    .line 647
    :cond_14
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v11, "DDS set to other SIM"

    invoke-static {v10, v2, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 650
    .end local v9    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_15
    :goto_6
    goto/16 :goto_2

    .line 596
    .end local v4    # "lastErrorCode":I
    :pswitch_d
    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/util/AsyncResult;

    .line 597
    .local v4, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v9, v4, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/config/ConfigModule;->onSimRefresh(I)V

    .line 598
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v9

    if-eqz v9, :cond_16

    .line 599
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v10, "sim state changed, reset to MSISDN_FROM_PAU"

    invoke-static {v9, v2, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 600
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->resetMsisdnFromPau(I)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 598
    :cond_16
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 577
    .end local v4    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_e
    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/util/AsyncResult;

    .line 578
    .local v4, "r":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v9, v4, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 579
    .local v9, "simslot":I
    invoke-direct {v0, v9}, Lcom/sec/internal/ims/config/ConfigModule;->onSimReady(I)V

    .line 580
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 583
    .end local v4    # "r":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v9    # "simslot":I
    :pswitch_f
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAvailableNetwork(I)Landroid/util/Pair;

    .line 584
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 585
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_18

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 586
    .local v9, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v10

    if-eqz v10, :cond_17

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v10, v11, :cond_17

    .line 587
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v11, "task is set as IDLE because of dds change."

    invoke-static {v10, v2, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 588
    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 590
    .end local v9    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_17
    goto :goto_7

    .line 592
    :cond_18
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Network configs are reset"

    invoke-static {v4, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 593
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 572
    :pswitch_10
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/config/ConfigModule;->setDualSimRcsAutoConfig(Z)V

    .line 573
    const/4 v4, 0x2

    invoke-virtual {v0, v4, v2, v13, v14}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 574
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 553
    :pswitch_11
    if-eqz v3, :cond_1c

    .line 554
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsProfile(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 555
    iget-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoConfig:Z

    if-nez v4, :cond_1a

    .line 556
    iget-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    if-nez v4, :cond_19

    .line 557
    iput-boolean v15, v0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoConfig:Z

    .line 559
    :cond_19
    iget-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->changeOpMode(Z)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 561
    :cond_1a
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "pending AutoConfig mIsRcsEnabled: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v10, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 564
    :cond_1b
    iget-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->changeOpMode(Z)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 567
    :cond_1c
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "changeOpMode is failed"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 537
    :pswitch_12
    if-eqz v3, :cond_1d

    .line 538
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mVerificationCode:Ljava/lang/String;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->sendVerificationCode(Ljava/lang/String;)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 540
    :cond_1d
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "sendVerificationCode is failed"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 529
    :pswitch_13
    if-eqz v3, :cond_1e

    .line 530
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mListener:Lcom/sec/ims/IAutoConfigurationListener;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 532
    :cond_1e
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "unregisterAutoConfigurationListener is failed"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 521
    :pswitch_14
    if-eqz v3, :cond_1f

    .line 522
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mListener:Lcom/sec/ims/IAutoConfigurationListener;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V

    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 524
    :cond_1f
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "registerAutoConfigurationListener is failed"

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 288
    :pswitch_15
    iput-boolean v15, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNeedResetConfig:Z

    .line 289
    iget-object v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v9

    .line 290
    .local v9, "rtlst":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_8
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_21

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 291
    .restart local v11    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v12

    if-eqz v12, :cond_20

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v12

    if-eqz v12, :cond_20

    .line 292
    iget-object v12, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v4, 0x8f

    invoke-virtual {v12, v4, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendDeregister(II)V

    .line 294
    .end local v11    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_20
    const/4 v4, 0x3

    goto :goto_8

    .line 295
    :cond_21
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v4

    invoke-virtual {v4, v15}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setIsTriggeredByNrcr(Z)V

    .line 298
    .end local v9    # "rtlst":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :pswitch_16
    sget-object v4, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->PUSH_SMS:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {v0, v2, v4}, Lcom/sec/internal/ims/config/ConfigModule;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    move-object/from16 v18, v8

    goto/16 :goto_d

    .line 414
    :pswitch_17
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "HANDLE_AUTO_CONFIG_COMPLETE:"

    invoke-static {v4, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 415
    iget v4, v1, Landroid/os/Message;->arg1:I

    .line 416
    .local v4, "oldVersion":I
    iget v9, v1, Landroid/os/Message;->arg2:I

    .line 417
    .local v9, "newVersion":I
    if-nez v3, :cond_22

    .line 418
    const/16 v16, 0x2c4

    goto :goto_9

    :cond_22
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->getLastErrorCode()I

    move-result v16

    :goto_9
    move/from16 v17, v16

    .line 420
    .local v17, "lastErrorCode":I
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v16

    .line 422
    .local v16, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    sget-object v14, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Autoconfig complete: old version = "

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ", new version = "

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, ", last errorcode = "

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v15, v17

    .end local v17    # "lastErrorCode":I
    .local v15, "lastErrorCode":I
    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v2, v10}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 425
    const v10, 0x13000006

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ",OV:"

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ",NV:"

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, ",LEC:"

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 428
    const/4 v10, 0x1

    .line 429
    .local v10, "localConfigUsedState":Z
    iget-boolean v13, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    if-eqz v13, :cond_23

    if-lez v9, :cond_23

    const/16 v13, 0x3b

    if-eq v9, v13, :cond_23

    .line 430
    const/4 v10, 0x0

    .line 432
    :cond_23
    sget-object v13, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "localConfigUsedState: "

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    const v1, 0x1300000c

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, ",LCUS:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v1, v13}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 435
    invoke-interface {v6, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->updateLocalConfigUsedState(Z)V

    .line 437
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "HANDLE_AUTO_CONFIG_COMPLETE: mAcsTryReason = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsTryReason(I)Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v1, v2, v13}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 439
    const/16 v1, 0x3db

    if-eq v15, v1, :cond_27

    .line 440
    iget-object v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsAcsFirstTryList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/16 v13, 0xc8

    if-nez v1, :cond_24

    if-ne v15, v13, :cond_24

    if-gez v9, :cond_25

    .line 441
    :cond_24
    invoke-direct {v0, v9, v15, v2}, Lcom/sec/internal/ims/config/ConfigModule;->sendRCSAInfoToHQM(III)Z

    .line 442
    iget-object v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsAcsFirstTryList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 443
    iget-object v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsAcsFirstTryList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v17, 0x0

    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-interface {v1, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    :cond_25
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 448
    .local v1, "cv":Landroid/content/ContentValues;
    const/16 v13, 0xc8

    if-ne v15, v13, :cond_26

    .line 449
    const/4 v13, 0x1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v13, "RACC"

    invoke-virtual {v1, v13, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_a

    .line 451
    :cond_26
    const/4 v13, 0x1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v13, "RACF"

    invoke-virtual {v1, v13, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 453
    :goto_a
    const/4 v13, 0x1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string/jumbo v14, "overwrite_mode"

    invoke-virtual {v1, v14, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 454
    iget-object v13, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v14, "DRCS"

    invoke-static {v2, v13, v14, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 457
    .end local v1    # "cv":Landroid/content/ContentValues;
    :cond_27
    const/16 v1, 0x320

    if-ne v15, v1, :cond_29

    .line 458
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v13, "SSL Handshake failed. send EVENT_NEW_RCS_CONFIGURATION_NEEDED"

    invoke-static {v1, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->startAcsWithDelay(I)V

    .line 460
    iget-object v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mOnCompleteList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 461
    .local v1, "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_28

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v13, :cond_28

    .line 462
    new-instance v13, Landroid/os/Bundle;

    invoke-direct {v13}, Landroid/os/Bundle;-><init>()V

    .line 463
    .local v13, "bundle":Landroid/os/Bundle;
    invoke-virtual {v13, v11, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 464
    invoke-virtual {v13, v12, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 465
    iput-object v13, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 466
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 467
    iget-object v11, v0, Lcom/sec/internal/ims/config/ConfigModule;->mOnCompleteList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 468
    .end local v13    # "bundle":Landroid/os/Bundle;
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 461
    :cond_28
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 472
    .end local v1    # "onComplete":Landroid/os/Message;
    :cond_29
    if-eqz v16, :cond_2a

    invoke-interface/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ISimManager;->isSimAvailable()Z

    move-result v1

    if-nez v1, :cond_2a

    const/16 v1, 0x2c4

    if-ne v15, v1, :cond_2a

    .line 474
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v11, "autoconfiguration failed because sim is unavailable."

    invoke-static {v1, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    move-object/from16 v18, v8

    goto/16 :goto_13

    .line 478
    :cond_2a
    iget-object v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mOnCompleteList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 479
    .restart local v1    # "onComplete":Landroid/os/Message;
    if-eqz v1, :cond_2c

    .line 480
    sget-object v13, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v14, "send complete message"

    invoke-static {v13, v2, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 481
    if-eqz v9, :cond_2b

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v13, :cond_2b

    .line 482
    iget-object v13, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-object/from16 v18, v8

    const/16 v17, 0x0

    .end local v8    # "rcsAs":Ljava/lang/String;
    .restart local v18    # "rcsAs":Ljava/lang/String;
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-interface {v13, v14, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 481
    .end local v18    # "rcsAs":Ljava/lang/String;
    .restart local v8    # "rcsAs":Ljava/lang/String;
    :cond_2b
    move-object/from16 v18, v8

    .line 484
    .end local v8    # "rcsAs":Ljava/lang/String;
    .restart local v18    # "rcsAs":Ljava/lang/String;
    :goto_b
    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    .line 485
    .local v8, "bundle":Landroid/os/Bundle;
    invoke-virtual {v8, v11, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 486
    invoke-virtual {v8, v12, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 487
    iput-object v8, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 488
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 489
    const/4 v1, 0x0

    .line 490
    iget-object v11, v0, Lcom/sec/internal/ims/config/ConfigModule;->mOnCompleteList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 491
    .end local v8    # "bundle":Landroid/os/Bundle;
    goto/16 :goto_c

    .end local v18    # "rcsAs":Ljava/lang/String;
    .local v8, "rcsAs":Ljava/lang/String;
    :cond_2c
    move-object/from16 v18, v8

    .end local v8    # "rcsAs":Ljava/lang/String;
    .restart local v18    # "rcsAs":Ljava/lang/String;
    iget-boolean v8, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    if-eqz v8, :cond_2d

    .line 492
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v11, "config info is changed, send complete message"

    invoke-static {v8, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    const v8, 0x1300000d

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ",CONINFO:CHA"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 494
    invoke-virtual {v0, v2, v15}, Lcom/sec/internal/ims/config/ConfigModule;->onNewRcsConfigurationAvailable(II)V

    goto :goto_c

    .line 496
    :cond_2d
    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v8

    if-nez v8, :cond_2e

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v8, :cond_2e

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v8, :cond_2e

    if-ne v4, v9, :cond_2e

    .line 499
    const v8, 0x1300000e

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ",CONINFO:NONCHA"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 500
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string/jumbo v11, "same version. no event"

    invoke-virtual {v8, v2, v11}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    goto :goto_c

    .line 502
    :cond_2e
    const v8, 0x1300000f

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ",NEEDRECON"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 503
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v11, "no exist complete message. send EVENT_RECONFIGURATION"

    invoke-virtual {v8, v2, v11}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 504
    invoke-virtual {v0, v2, v15}, Lcom/sec/internal/ims/config/ConfigModule;->onNewRcsConfigurationAvailable(II)V

    .line 507
    :goto_c
    iget-boolean v8, v0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoConfig:Z

    if-eqz v8, :cond_42

    .line 508
    const/4 v8, 0x0

    iput-boolean v8, v0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoConfig:Z

    .line 509
    iget-boolean v11, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsEnabled:Z

    if-eqz v11, :cond_42

    .line 510
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 511
    const/16 v11, 0x9

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/config/ConfigModule;->removeMessages(I)V

    .line 512
    const/4 v12, 0x0

    invoke-virtual {v0, v11, v2, v8, v12}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 513
    const/4 v11, 0x2

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/config/ConfigModule;->removeMessages(I)V

    .line 514
    invoke-virtual {v0, v11, v2, v8, v12}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_13

    .line 241
    .end local v1    # "onComplete":Landroid/os/Message;
    .end local v4    # "oldVersion":I
    .end local v9    # "newVersion":I
    .end local v10    # "localConfigUsedState":Z
    .end local v15    # "lastErrorCode":I
    .end local v16    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v18    # "rcsAs":Ljava/lang/String;
    .restart local v8    # "rcsAs":Ljava/lang/String;
    :pswitch_18
    move-object/from16 v18, v8

    .end local v8    # "rcsAs":Ljava/lang/String;
    .restart local v18    # "rcsAs":Ljava/lang/String;
    const/4 v1, 0x1

    goto :goto_e

    .end local v18    # "rcsAs":Ljava/lang/String;
    .restart local v8    # "rcsAs":Ljava/lang/String;
    :pswitch_19
    move-object/from16 v18, v8

    .line 301
    .end local v8    # "rcsAs":Ljava/lang/String;
    .restart local v18    # "rcsAs":Ljava/lang/String;
    :goto_d
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartForceCmd:Z

    .line 304
    :goto_e
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {v4, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    if-nez v3, :cond_2f

    .line 306
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "workflow is null. try init workflow and start again"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    const/4 v1, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2, v4, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 308
    const/4 v8, 0x2

    invoke-virtual {v0, v8, v2, v4, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 309
    goto/16 :goto_13

    .line 311
    :cond_2f
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "HANDLE_AUTO_CONFIG_START:"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 313
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->isGcEnabledChange(I)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 314
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Change the GC RCS policy, clear AutoConfig Storage"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 315
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->clearAutoConfigStorage()V

    .line 316
    const/4 v1, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->setIsGcEnabledChange(ZI)V

    .line 319
    :cond_30
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->checkNetworkConnectivity()Z

    move-result v1

    if-nez v1, :cond_31

    .line 320
    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/config/ConfigModule;->tryAutoConfig(Lcom/sec/internal/ims/config/interfaces/IWorkflow;I)V

    .line 321
    goto/16 :goto_13

    .line 324
    :cond_31
    iget-boolean v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    if-eqz v1, :cond_32

    .line 325
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isAcsCompleted()Z

    move-result v1

    .line 326
    .local v1, "isAcsCompleted":Z
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loadCurConfig with isAcsCompleted: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    invoke-interface {v3, v1}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->loadCurConfig(Z)V

    .line 328
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "send HANDLE_AUTO_CONFIG_RESTART"

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v8, 0x14

    invoke-virtual {v0, v8, v4}, Lcom/sec/internal/ims/config/ConfigModule;->removeMessages(ILjava/lang/Object;)V

    .line 330
    const/4 v4, 0x0

    const/4 v9, 0x0

    invoke-virtual {v0, v8, v2, v9, v4}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 331
    goto/16 :goto_13

    .line 334
    .end local v1    # "isAcsCompleted":Z
    :cond_32
    const/4 v9, 0x0

    iget-object v1, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 335
    const-string/jumbo v4, "rcs_auto_config_pdn"

    invoke-static {v1, v2, v4, v9}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v1

    .line 336
    .local v1, "autoConfigPdn":I
    const-string/jumbo v4, "ps_only_network"

    const/4 v8, 0x1

    if-ne v1, v8, :cond_33

    .line 337
    iget-object v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mNetworkLists:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/HashMap;

    const/4 v10, 0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3a

    .line 338
    iget-object v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v9, v2, v8}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    goto/16 :goto_11

    .line 342
    :cond_33
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/config/ConfigModule;->isMobileDataOn()Z

    move-result v8

    if-eqz v8, :cond_36

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->isRoamingMobileDataOn(I)Z

    move-result v8

    if-nez v8, :cond_34

    goto :goto_10

    .line 367
    :cond_34
    invoke-interface {v6, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_35

    .line 368
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/config/ConfigModule;->isMobileDataOn()Z

    move-result v8

    if-eqz v8, :cond_3a

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/config/ConfigModule;->isWifiSwitchOn()Z

    move-result v8

    if-eqz v8, :cond_3a

    .line 369
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Mobile Data ON & WIFI ON case for PS only network."

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getCurrentRcsConfigVersion(I)I

    move-result v8

    .line 371
    .local v8, "version":I
    nop

    .line 372
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 371
    const/4 v10, 0x3

    invoke-virtual {v0, v10, v8, v8, v9}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_11

    .line 367
    .end local v8    # "version":I
    :cond_35
    :goto_f
    goto :goto_11

    .line 343
    :cond_36
    :goto_10
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Mobile Data is off or roaming data off in roaming area"

    invoke-static {v8, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 344
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getCurrentRcsConfigVersion(I)I

    move-result v8

    .line 345
    .restart local v8    # "version":I
    const-string/jumbo v9, "wifi"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3d

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/config/ConfigModule;->isWifiSwitchOn()Z

    move-result v9

    if-nez v9, :cond_37

    goto/16 :goto_12

    .line 351
    :cond_37
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v10, "Mobile Data is off but WiFi is on"

    invoke-static {v9, v2, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 352
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v9, :cond_38

    .line 353
    const/4 v9, 0x0

    iput-boolean v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mMobileNetwork:Z

    .line 356
    :cond_38
    invoke-interface {v6, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_39

    .line 357
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v10, "WiFi is on. Register to VOLTE to receive OTP message for PS only network"

    invoke-static {v9, v2, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 358
    nop

    .line 359
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 358
    const/4 v10, 0x3

    invoke-virtual {v0, v10, v8, v8, v9}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_f

    .line 361
    :cond_39
    const/4 v10, 0x3

    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v11, "Mobile Data is off but WiFi is on. So wait 20 seconds."

    invoke-static {v9, v2, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 362
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/config/ConfigModule;->removeMessages(I)V

    .line 363
    nop

    .line 364
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 363
    invoke-virtual {v0, v10, v8, v8, v9}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    const-wide/16 v10, 0x4e20

    invoke-virtual {v0, v9, v10, v11}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_f

    .line 377
    .end local v8    # "version":I
    :cond_3a
    :goto_11
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Auto Config Start: ReadyNetwork = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", Start command = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    .line 378
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 377
    invoke-static {v8, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 379
    iget-object v8, v0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_3b

    .line 380
    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/config/ConfigModule;->tryAutoConfig(Lcom/sec/internal/ims/config/interfaces/IWorkflow;I)V

    goto/16 :goto_13

    .line 382
    :cond_3b
    invoke-interface {v6, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3c

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v4, :cond_42

    .line 383
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->getAvailableNetwork(I)Landroid/util/Pair;

    move-result-object v4

    if-nez v4, :cond_42

    .line 384
    :cond_3c
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "No conditions satisfied to start Auto Config, proceed to VOLTE REG"

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-virtual {v0, v8, v9, v9, v4}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_13

    .line 346
    .restart local v8    # "version":I
    :cond_3d
    :goto_12
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v9, "Both Mobile Data and WiFi are off, skip autoconfig"

    invoke-static {v4, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 347
    nop

    .line 348
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 347
    const/4 v9, 0x3

    invoke-virtual {v0, v9, v8, v8, v4}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 349
    goto/16 :goto_13

    .line 243
    .end local v1    # "autoConfigPdn":I
    .end local v18    # "rcsAs":Ljava/lang/String;
    .local v8, "rcsAs":Ljava/lang/String;
    :pswitch_1a
    move-object/from16 v18, v8

    .end local v8    # "rcsAs":Ljava/lang/String;
    .restart local v18    # "rcsAs":Ljava/lang/String;
    if-nez v3, :cond_41

    .line 244
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "HANDLE_AUTO_CONFIG_INIT:"

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 246
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->rcsProfileInit(I)Z

    move-result v1

    if-nez v1, :cond_3e

    .line 247
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "SIM is not ready. skip init workflow"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    goto/16 :goto_13

    .line 251
    :cond_3e
    new-instance v1, Landroid/os/HandlerThread;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "workflowThread_"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 252
    .local v1, "workflowThread":Landroid/os/HandlerThread;
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 253
    new-instance v4, Lcom/sec/internal/ims/config/CustomizationManager;

    invoke-direct {v4}, Lcom/sec/internal/ims/config/CustomizationManager;-><init>()V

    .line 254
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 253
    invoke-virtual {v4, v8, v9, v0, v2}, Lcom/sec/internal/ims/config/CustomizationManager;->getConfigManager(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;I)Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    move-result-object v3

    .line 256
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->clearWorkFlowThread(I)V

    .line 257
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowThreadList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    if-nez v3, :cond_3f

    .line 261
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "workflow is null. skip init workflow"

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    const/4 v4, 0x0

    .line 263
    .local v4, "version":I
    nop

    .line 264
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 263
    const/4 v9, 0x3

    invoke-virtual {v0, v9, v4, v4, v8}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 265
    goto/16 :goto_13

    .line 267
    .end local v4    # "version":I
    :cond_3f
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->init()V

    .line 268
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsAcsFirstTryList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->isACSFirstTry(I)Z

    move-result v9

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {v4, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "workflow is created and init"

    invoke-static {v4, v2, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 270
    const v4, 0x1300000b

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ",WF:CR"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 271
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "mIsReceivedSimRefresh: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, " mIsReceivedSimReady: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimReady:Z

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iget-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    if-eqz v4, :cond_40

    iget-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    if-eqz v4, :cond_40

    iget-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimReady:Z

    if-eqz v4, :cond_40

    .line 274
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "clear config info"

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->clearAutoConfigStorage()V

    .line 276
    const/4 v4, 0x0

    iput-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    .line 277
    iput-boolean v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimReady:Z

    .line 279
    .end local v1    # "workflowThread":Landroid/os/HandlerThread;
    :cond_40
    goto :goto_13

    .line 280
    :cond_41
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "re-init Workflow if needed."

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    invoke-interface {v3}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->reInitIfNeeded()V

    .line 284
    nop

    .line 739
    :cond_42
    :goto_13
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_16
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public hasAcsCompleteMessage()Z
    .locals 1

    .line 922
    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->hasMessages(I)Z

    move-result v0

    return v0
.end method

.method public hasAcsProfile(I)Z
    .locals 8
    .param p1, "phoneId"    # I

    .line 1300
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "hasAcsProfile:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1301
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsAvailable(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1302
    return v1

    .line 1305
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getProfileList(I)[Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1306
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no profile found."

    invoke-static {v0, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1307
    return v1

    .line 1309
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1310
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->UNKNOWN:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    .line 1311
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "hasAcsProfile: no SIM loaded"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    return v1

    .line 1314
    :cond_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getGlobalGcEnabled(I)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityActivated(I)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->checkSupportSimMobilityForRcsEur(I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1315
    const/4 v2, 0x0

    .line 1316
    .local v2, "mobilityRCS":Z
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getProfileList(I)[Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v3, v5

    .line 1317
    .local v6, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1318
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "hasAcsProfile: RCS is enabled in SIM mobility"

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1319
    const/4 v2, 0x1

    .line 1320
    goto :goto_1

    .line 1316
    .end local v6    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1323
    :cond_4
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1324
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1325
    const/4 v2, 0x1

    .line 1328
    :cond_5
    if-nez v2, :cond_6

    .line 1329
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "hasAcsProfile: This is a other country SIM, RCS disabled in SIM mobility"

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1330
    return v1

    .line 1333
    .end local v2    # "mobilityRCS":Z
    :cond_6
    const/4 v2, 0x0

    .line 1334
    .local v2, "isAutoConfigRequired":Z
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getProfileList(I)[Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    array-length v4, v3

    :goto_2
    if-ge v1, v4, :cond_8

    aget-object v5, v3, v1

    .line 1335
    .local v5, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v6

    if-eqz v6, :cond_7

    .line 1336
    const/4 v2, 0x1

    .line 1337
    goto :goto_3

    .line 1334
    .end local v5    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1340
    :cond_8
    :goto_3
    return v2
.end method

.method public isDualSimRcsAutoConfig()Z
    .locals 1

    .line 2085
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mDualSimRcsAutoConfig:Z

    return v0
.end method

.method public isRcsAvailable(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 1344
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isRcsAvailable:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1346
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1347
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1348
    return v1

    .line 1350
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->hasNoSim()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1351
    return v1

    .line 1354
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1355
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "DDS set to other SIM"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1356
    return v1

    .line 1359
    :cond_2
    const/4 v2, 0x1

    .line 1363
    .local v2, "isRcsUserSettingEnabled":Z
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x1

    if-eq v3, v4, :cond_3

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_4

    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 1364
    invoke-static {v3, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "jibe"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1365
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const/4 v4, -0x1

    invoke-static {v3, v4, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v3

    if-ne v3, v5, :cond_5

    move v3, v5

    goto :goto_0

    :cond_5
    move v3, v1

    :goto_0
    move v2, v3

    .line 1369
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string/jumbo v4, "rcs"

    invoke-static {v3, v4, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v5, :cond_7

    if-eqz v2, :cond_7

    move v1, v5

    :cond_7
    return v1
.end method

.method public isRcsUpRemoteConfig(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 2344
    const/4 v0, 0x0

    .line 2345
    .local v0, "result":Z
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 2346
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getAutoconfigSourceWithFeature(Landroid/content/Context;II)I

    move-result v2

    .line 2348
    .local v2, "autoconfigSource":I
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v3, :cond_0

    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v3, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "jibe"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 2349
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsProfile(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    if-nez v2, :cond_0

    .line 2351
    const/4 v0, 0x1

    .line 2353
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isRcsUpRemoteConfig: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2354
    return v0
.end method

.method public isValidAcsVersion(I)Z
    .locals 12
    .param p1, "phoneId"    # I

    .line 1213
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isValidAcsVersion:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1215
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1216
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1217
    return v1

    .line 1219
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->hasNoSim()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1220
    return v1

    .line 1222
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1223
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "DDS set to other SIM"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1224
    return v1

    .line 1226
    :cond_2
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 1227
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getGlobalGcEnabled(I)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityActivated(I)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->checkSupportSimMobilityForRcsEur(I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1228
    const/4 v3, 0x0

    .line 1229
    .local v3, "mobilityRCS":Z
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getProfileList(I)[Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty([Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1230
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isValidAcsVersion: no profile found."

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 1232
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getProfileList(I)[Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_0
    if-ge v6, v5, :cond_5

    aget-object v7, v4, v6

    .line 1233
    .local v7, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1234
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isValidAcsVersion: RCS is enabled in SIM mobility"

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1235
    const/4 v3, 0x1

    .line 1236
    goto :goto_1

    .line 1232
    .end local v7    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1240
    :cond_5
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 1241
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 1242
    const/4 v3, 0x1

    .line 1245
    :cond_6
    if-nez v3, :cond_7

    .line 1246
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isValidAcsVersion: This is a other country SIM, RCS disabled in SIM mobility"

    invoke-static {v4, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1247
    return v1

    .line 1250
    .end local v3    # "mobilityRCS":Z
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v3, v1, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_8

    move v3, v4

    goto :goto_2

    :cond_8
    move v3, v1

    .line 1253
    .local v3, "userSetting":Z
    :goto_2
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsConfVersion(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1255
    .local v5, "version":Ljava/lang/Integer;
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isAcsCompleted()Z

    move-result v6

    .line 1256
    .local v6, "isRcsAcsCompleted":Z
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v7, p1}, Lcom/sec/internal/ims/config/ImsUtil;->checkMdmRcsStatus(Landroid/content/Context;I)Z

    move-result v7

    .line 1257
    .local v7, "mdmrcsstatus":Z
    sget-object v8, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "RCS switch: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, ", version: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", isRcsAcsCompleted: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, p1, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1260
    if-nez v7, :cond_9

    .line 1261
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "RCS service isn\'t allowed by MDM"

    invoke-static {v4, p1, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1262
    return v1

    .line 1265
    :cond_9
    const-string v8, ". This shouldn\'t happen!"

    const-string v9, "RCS switch is on & config version: "

    if-nez v6, :cond_a

    .line 1266
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1268
    return v3

    .line 1271
    :cond_a
    if-nez v3, :cond_d

    .line 1273
    iget-object v10, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v10, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v10

    .line 1274
    .local v10, "rcsAs":Ljava/lang/String;
    sget-object v11, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v11, :cond_b

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v11, :cond_c

    :cond_b
    const-string v11, "jibe"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d

    .line 1275
    :cond_c
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "userSetting is disabled"

    invoke-static {v4, p1, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1276
    return v1

    .line 1280
    .end local v10    # "rcsAs":Ljava/lang/String;
    :cond_d
    if-eqz v5, :cond_10

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-eqz v10, :cond_10

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v10

    const/4 v11, -0x3

    if-ne v10, v11, :cond_e

    goto :goto_3

    .line 1286
    :cond_e
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-gez v10, :cond_f

    .line 1290
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, p1, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1292
    return v1

    .line 1295
    :cond_f
    return v4

    .line 1282
    :cond_10
    :goto_3
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "version is improper : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, p1, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1283
    return v1
.end method

.method public isWaitAutoconfig(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 938
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 939
    .local v0, "phoneId":I
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isWaitAutoConfig:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 941
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 942
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->getGlobalGcEnabled(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityActivated(I)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->checkSupportSimMobilityForRcsEur(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 943
    const/4 v2, 0x0

    .line 944
    .local v2, "mobilityRCS":Z
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 945
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isWaitAutoConfig: RCS is enabled in SIM mobility"

    invoke-static {v4, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 946
    const/4 v2, 0x1

    goto :goto_0

    .line 947
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 948
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 949
    const/4 v2, 0x1

    .line 952
    :cond_1
    :goto_0
    if-nez v2, :cond_2

    .line 953
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "isWaitAutoConfig: This is a other country SIM, RCS disabled in SIM mobility"

    invoke-static {v4, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 954
    return v3

    .line 957
    .end local v2    # "mobilityRCS":Z
    :cond_2
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsAvailable(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 958
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isAcsCompleted()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->needForceAcs()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 959
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v2

    return v2

    .line 961
    :cond_4
    return v3
.end method

.method public notifyDefaultSmsChanged(I)V
    .locals 18
    .param p1, "phoneId"    # I

    .line 1993
    move-object/from16 v0, p0

    move/from16 v1, p1

    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "notifyDefaultSmsChanged:"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1994
    iget-object v2, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v2

    .line 1995
    .local v2, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-nez v2, :cond_0

    .line 1996
    return-void

    .line 1999
    :cond_0
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 2000
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v4, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    .line 2001
    .local v4, "rcsAs":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_MSG_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/config/ConfigModule;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 2003
    iget-object v5, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v6, "defaultmsgappinuse"

    invoke-static {v5, v6, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v5, v6, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    move v5, v7

    .line 2005
    .local v5, "isSmsDefault":Z
    :goto_0
    iget-object v8, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    .line 2006
    const-string/jumbo v9, "support_chat_on_default_mms_app"

    invoke-static {v8, v1, v9, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v8

    .line 2007
    .local v8, "supportchatpolicy":I
    iget-object v9, v0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const/4 v10, -0x1

    invoke-static {v9, v10, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v9

    if-ne v9, v10, :cond_2

    move v9, v6

    goto :goto_1

    :cond_2
    move v9, v7

    .line 2009
    .local v9, "isRcsUserSettingNotSet":Z
    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v10

    if-eqz v10, :cond_3

    const-string v10, "jibe"

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 2010
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(I)Z

    move-result v10

    if-eqz v10, :cond_3

    if-eqz v9, :cond_3

    .line 2011
    const/4 v8, 0x0

    .line 2013
    :cond_3
    const v10, 0x1300000a

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ","

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2015
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "notifyDefaultSmsChanged - SupportChat Type : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v1, v11}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 2017
    if-eq v8, v6, :cond_11

    const-string v10, "MsgApp is changed"

    const/16 v11, 0x24

    const-string v12, "notifyDefaultSmsChanged - setStateforACS"

    const/4 v13, 0x2

    if-eq v8, v13, :cond_c

    const/4 v14, 0x3

    if-eq v8, v14, :cond_7

    const/4 v6, 0x4

    if-eq v8, v6, :cond_6

    const/4 v6, 0x5

    if-eq v8, v6, :cond_4

    goto/16 :goto_7

    .line 2070
    :cond_4
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_12

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2071
    .local v10, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v11

    if-eqz v11, :cond_5

    .line 2072
    sget-object v11, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v11, v1, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2073
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 2074
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/config/ConfigModule;->setStateforTriggeringACS(I)V

    .line 2075
    invoke-virtual {v0, v7, v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    .line 2077
    .end local v10    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_5
    goto :goto_2

    .line 2065
    :cond_6
    const/16 v6, 0x10

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/config/ConfigModule;->removeMessages(I)V

    .line 2066
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/config/ConfigModule;->startAcsWithDelay(I)V

    .line 2067
    goto/16 :goto_7

    .line 2044
    :cond_7
    iget v12, v0, Lcom/sec/internal/ims/config/ConfigModule;->mCallState:I

    if-eqz v12, :cond_8

    .line 2045
    iput-boolean v6, v0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingDeregi:Z

    .line 2046
    sget-object v6, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Pending deregistration on active call when MsgApp is changed"

    invoke-static {v6, v1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2047
    goto/16 :goto_7

    .line 2050
    :cond_8
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2051
    .local v14, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    new-array v15, v13, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v16, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v16, v15, v7

    sget-object v16, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v16, v15, v6

    invoke-virtual {v14, v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 2052
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v15

    const/16 v13, 0xf

    if-eq v15, v13, :cond_9

    .line 2053
    invoke-virtual {v14, v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 2055
    iget-object v13, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v13, v14, v7, v6, v10}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_4

    .line 2057
    :cond_9
    if-eqz v5, :cond_a

    .line 2058
    iget-object v13, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 2061
    .end local v14    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_a
    :goto_4
    const/4 v13, 0x2

    goto :goto_3

    .line 2062
    :cond_b
    goto :goto_7

    .line 2025
    :cond_c
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_10

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2026
    .restart local v14    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v15

    if-eqz v15, :cond_e

    .line 2027
    if-eqz v5, :cond_d

    .line 2028
    sget-object v15, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v15, v1, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2029
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 2030
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/config/ConfigModule;->setStateforTriggeringACS(I)V

    .line 2031
    invoke-virtual {v0, v7, v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    const/4 v15, 0x2

    goto :goto_6

    .line 2033
    :cond_d
    const/4 v15, 0x2

    new-array v11, v15, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v17, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v17, v11, v7

    sget-object v17, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v17, v11, v6

    invoke-virtual {v14, v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v11

    if-eqz v11, :cond_f

    .line 2034
    const/16 v11, 0x24

    invoke-virtual {v14, v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 2036
    iget-object v11, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v11, v14, v7, v6, v10}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_6

    .line 2026
    :cond_e
    const/4 v15, 0x2

    .line 2040
    .end local v14    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_f
    :goto_6
    const/16 v11, 0x24

    goto :goto_5

    .line 2041
    :cond_10
    goto :goto_7

    .line 2019
    :cond_11
    iget-object v6, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v10, 0x89

    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->removeMessages(I)V

    .line 2020
    iget-object v6, v0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/4 v11, 0x0

    invoke-virtual {v0, v10, v1, v7, v11}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 2022
    nop

    .line 2082
    :cond_12
    :goto_7
    return-void
.end method

.method public onDefaultSmsPackageChanged()V
    .locals 4

    .line 2252
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDefaultSmsPackageChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2254
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 2255
    const/16 v1, 0x13

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 2254
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2257
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public onNewRcsConfigurationAvailable(II)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "lastErrorCode"    # I

    .line 931
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 932
    .local v0, "bundle":Landroid/os/Bundle;
    const-string/jumbo v1, "phoneId"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 933
    const-string v1, "lastError"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 934
    const/16 v1, 0xe

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 935
    return-void
.end method

.method public onNewRcsConfigurationNeeded(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V
    .locals 3
    .param p1, "ownIdentity"    # Ljava/lang/String;
    .param p2, "service"    # Ljava/lang/String;
    .param p3, "callback"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 1821
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1822
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1823
    invoke-static {p3}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1827
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1828
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    if-eqz v0, :cond_0

    invoke-virtual {v0, p2, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByImsi(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1830
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :goto_0
    if-eqz v1, :cond_1

    .line 1831
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->startAcs(I)V

    .line 1833
    const/4 v2, 0x1

    iput v2, p3, Landroid/os/Message;->arg1:I

    goto :goto_1

    .line 1835
    :cond_1
    const/4 v2, 0x0

    iput v2, p3, Landroid/os/Message;->arg1:I

    .line 1838
    :goto_1
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 1839
    return-void
.end method

.method public onRegistrationStatusChanged(ZILcom/sec/ims/ImsRegistration;)V
    .locals 8
    .param p1, "registered"    # Z
    .param p2, "errorCode"    # I
    .param p3, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 1863
    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 1864
    .local v0, "phoneId":I
    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 1865
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationStatusChanged: ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] registered["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, "], response ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "], 403Forbidden Count ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1867
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",EC:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",CNT:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x13000009

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1869
    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 1870
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v3, 0x0

    if-nez p1, :cond_3

    .line 1871
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v4, v0}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    .line 1872
    .local v4, "rcsAs":Ljava/lang/String;
    const-string v5, "chatbot-communication"

    invoke-virtual {v1, v5}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 1873
    .local v5, "isRcsSupportChatbotService":Ljava/lang/Boolean;
    const-string v6, "jibe"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1874
    sget-object v6, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v6}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v6

    if-ne p2, v6, :cond_2

    .line 1875
    iget v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    add-int/lit8 v6, v6, 0x1

    iput v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    .line 1876
    iget v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    const/4 v7, 0x2

    if-lt v6, v7, :cond_0

    .line 1877
    sget-object v6, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Two consecutive 403 errors. Permanently prohibited."

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1878
    iput v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    goto :goto_0

    .line 1880
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v6, "403 error. Restart ACS"

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1881
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->startAcs(I)V

    goto :goto_0

    .line 1884
    :cond_1
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->UNAUTHORIZED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v3

    if-ne p2, v3, :cond_2

    .line 1894
    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/ConfigModule;->deleteConfiguration(I)V

    .line 1896
    .end local v4    # "rcsAs":Ljava/lang/String;
    .end local v5    # "isRcsSupportChatbotService":Ljava/lang/Boolean;
    :cond_2
    :goto_0
    goto :goto_2

    .line 1897
    :cond_3
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1898
    sget-object v4, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v5, "VoLTE regi. is done. It\'s time for RCS registration!"

    invoke-static {v4, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1899
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v4

    .line 1900
    .local v4, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1901
    .local v6, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/config/ConfigModule;->tryAutoconfiguration(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    .line 1902
    .end local v6    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    goto :goto_1

    .line 1904
    .end local v4    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_4
    invoke-virtual {p3}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1905
    iput v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    .line 1908
    :cond_5
    :goto_2
    return-void
.end method

.method protected onSimRefresh(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 832
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSimRefresh:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 833
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyStartCmdList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 834
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->clear()V

    .line 835
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mReadyNetwork:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 836
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->deregisterNetworkCallback(I)V

    .line 837
    iput v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    .line 838
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 839
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VZW"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VPP"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 840
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onSimRefresh: set mIsReceivedSimRefresh as true"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsReceivedSimRefresh:Z

    .line 844
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 845
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/config/interfaces/IWorkflow;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IWorkflow;->cleanup()V

    .line 846
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Remove Work flow "

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 847
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mWorkflowList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 849
    :cond_2
    return-void
.end method

.method protected onTelephonyCallStatusChanged(II)V
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "callState"    # I

    .line 852
    iput p2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mCallState:I

    .line 853
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onTelephonyCallStatusChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mCallState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 854
    iget v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mCallState:I

    if-nez v0, :cond_5

    .line 855
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v1, "defaultmsgappinuse"

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 857
    .local v0, "isSmsDefault":Z
    :goto_0
    iget-boolean v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoComplete:Z

    if-eqz v3, :cond_1

    .line 858
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingAutoComplete:Z

    .line 859
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 860
    .local v1, "bundle":Landroid/os/Bundle;
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->getAcsLastError()I

    move-result v2

    const-string v3, "lastError"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 861
    const/16 v2, 0xe

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .end local v1    # "bundle":Landroid/os/Bundle;
    goto :goto_3

    .line 862
    :cond_1
    iget-boolean v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingDeregi:Z

    if-eqz v3, :cond_5

    .line 863
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mPendingDeregi:Z

    .line 864
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v3

    .line 865
    .local v3, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-nez v3, :cond_2

    .line 866
    return-void

    .line 869
    :cond_2
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 870
    .local v5, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    const/4 v6, 0x2

    new-array v6, v6, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v7, v6, v2

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v7, v6, v1

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 871
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v6

    const/16 v7, 0xf

    if-eq v6, v7, :cond_3

    .line 872
    const/16 v6, 0x24

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 874
    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const-string v7, "MsgApp is changed"

    invoke-virtual {v6, v5, v2, v1, v7}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_2

    .line 876
    :cond_3
    if-eqz v0, :cond_4

    .line 877
    iget-object v6, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 880
    .end local v5    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_4
    :goto_2
    goto :goto_1

    .line 883
    .end local v0    # "isSmsDefault":Z
    .end local v3    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_5
    :goto_3
    return-void
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;I)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;
    .param p2, "phoneId"    # I

    .line 1146
    iput-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mListener:Lcom/sec/ims/IAutoConfigurationListener;

    .line 1147
    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    .line 1148
    return-void
.end method

.method public resetAcsTryReason(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 1775
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsTryReason:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 1776
    .local v0, "rsn":Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;
    if-eqz v0, :cond_0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    if-eq v0, v1, :cond_1

    .line 1777
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 1778
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsTryReason:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1780
    :cond_1
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;I)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 1161
    iput-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mMsisdnNumber:Ljava/lang/String;

    .line 1162
    const/16 v0, 0x15

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    .line 1163
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;I)V
    .locals 2
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 1156
    iput-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mVerificationCode:Ljava/lang/String;

    .line 1157
    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    .line 1158
    return-void
.end method

.method public setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "autoconfigTryReason"    # Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 1760
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setAutoconfigTryReason: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1761
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",TR:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13000005

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1762
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mAcsTryReason:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1763
    return-void
.end method

.method public setDualSimRcsAutoConfig(Z)V
    .locals 3
    .param p1, "isDualSimAcs"    # Z

    .line 2089
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setDualSimRcsAutoConfig: isDualSimAcs = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2090
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mDualSimRcsAutoConfig:Z

    .line 2091
    return-void
.end method

.method public setMsisdnFromPau(Lcom/sec/ims/ImsRegistration;)V
    .locals 7
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 2321
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getOwnNumber()Ljava/lang/String;

    move-result-object v0

    .line 2322
    .local v0, "msisdnFromPAU":Ljava/lang/String;
    if-eqz v0, :cond_2

    .line 2323
    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "+82"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2326
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IMSI_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getImsiFromPhoneId(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2327
    .local v1, "imsi":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v3, "msisdn_from_pau"

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2328
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "setMsisdnFromPau: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 2329
    const v2, 0x13000017

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "SET_SP_PAU"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2330
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v3, v1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->setSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2332
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendTryRegister(I)V

    .line 2334
    .end local v1    # "imsi":Ljava/lang/String;
    :cond_2
    return-void
.end method

.method public setRegisterFromApp(ZI)V
    .locals 7
    .param p1, "tryregi"    # Z
    .param p2, "phoneId"    # I

    .line 890
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setRegisterFromApp:"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 891
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v0

    .line 892
    .local v0, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-nez v0, :cond_0

    .line 893
    return-void

    .line 896
    :cond_0
    if-eqz p1, :cond_4

    .line 898
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 899
    .local v2, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v6, v3, v4

    .line 900
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 901
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "setRegisterFromApp: set AcsCompleteStatus as false"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsCompleteStatus(Z)V

    .line 904
    .end local v2    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    goto :goto_0

    .line 906
    :cond_2
    iget-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mIsRcsUpRemoteConfig:Z

    if-eqz v1, :cond_3

    .line 907
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "setRegisterFromApp: reset acsSettings"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->resetAcsSettings()V

    .line 911
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->FROM_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {p0, p2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 914
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendTryRegister(I)V

    .line 915
    return-void
.end method

.method public setStateforACSComplete(IILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)V
    .locals 12
    .param p1, "errorCode"    # I
    .param p2, "phoneId"    # I
    .param p3, "rtl"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    .line 768
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setStateforACSComplete : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 769
    if-nez p3, :cond_0

    .line 770
    return-void

    .line 772
    :cond_0
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsConfVersion(I)Ljava/lang/Integer;

    move-result-object v0

    .line 774
    .local v0, "version":Ljava/lang/Integer;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 775
    .local v1, "cv":Landroid/content/ContentValues;
    const-string v2, "RACV"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 776
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const-string v3, "DRCS"

    invoke-static {p2, v2, v3, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 778
    iget-object v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 779
    .local v2, "rcsAs":Ljava/lang/String;
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 780
    .local v4, "isRcsSupportChatbotService":Ljava/lang/Boolean;
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getProfiles()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/settings/ImsProfile;

    .line 781
    .local v6, "profile":Lcom/sec/ims/settings/ImsProfile;
    const-string v7, "chatbot-communication"

    invoke-virtual {v6, v7}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 782
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 783
    goto :goto_1

    .line 785
    .end local v6    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    goto :goto_0

    .line 786
    :cond_2
    :goto_1
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x2

    const-string v8, "jibe"

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 787
    .local v6, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    .line 788
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_PARAGUAY:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->PERSONAL_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    .line 789
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_GUATEMALA:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_PANAMA:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_COSTARICA:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    .line 790
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_HONDURAS:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_ELSALVADOR:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_NICARAGUA:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    .line 791
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->CLARO_DOMINICAN:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v10, :cond_3

    .line 792
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 793
    :cond_3
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->isThrottled()Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0xc8

    if-ne p1, v8, :cond_4

    if-eqz v0, :cond_4

    .line 794
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-lez v8, :cond_4

    iget v8, p0, Lcom/sec/internal/ims/config/ConfigModule;->m403ForbiddenCounter:I

    if-ge v8, v7, :cond_4

    .line 797
    sget-object v7, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v8, "releasePermanentBlock: register is blocked, release"

    invoke-static {v7, p2, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 798
    iget-object v7, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/4 v8, 0x7

    invoke-virtual {v7, p2, v8}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->releasePermanentBlock(II)V

    .line 801
    .end local v6    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_4
    goto/16 :goto_2

    .line 803
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v5

    invoke-virtual {v5, p2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->notifyAutoConfigDone(I)V

    .line 804
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v5, v6, p2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->notifyConfigured(ZI)V

    .line 806
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 808
    .local v9, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v10

    if-nez v10, :cond_6

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 809
    :cond_6
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    const-string v11, "mmtel"

    invoke-virtual {v10, v11}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_a

    .line 810
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    const-string v11, "mmtel-video"

    invoke-virtual {v10, v11}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_a

    .line 811
    :cond_7
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v10, v11, :cond_8

    .line 812
    sget-object v10, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v11, "RegisterTask setState: CONFIGURED"

    invoke-virtual {v10, p2, v11}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 813
    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto :goto_4

    .line 814
    :cond_8
    new-array v10, v7, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v11, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v11, v10, v3

    sget-object v11, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v11, v10, v6

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 816
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->getAcsVersion()I

    move-result v10

    if-eqz v10, :cond_9

    .line 817
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v10

    if-eqz v10, :cond_a

    const/4 v10, -0x1

    if-ne p1, v10, :cond_a

    :cond_9
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v10, v11, :cond_a

    if-eqz v0, :cond_a

    .line 818
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-lez v10, :cond_a

    .line 819
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v10

    if-eqz v10, :cond_a

    .line 820
    const-string v10, "autocofig is changed"

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 821
    const/16 v10, 0x20

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 823
    iget-object v10, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const-string v11, "AUTOCONFIG_CHANGED"

    invoke-virtual {v10, v9, v3, v6, v11}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 828
    .end local v9    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_a
    :goto_4
    goto/16 :goto_3

    .line 829
    :cond_b
    return-void
.end method

.method public showMSIDSNDialog()V
    .locals 1

    .line 1989
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendEmptyMessage(I)Z

    .line 1990
    return-void
.end method

.method public startAcs(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1842
    const/16 v0, 0x10

    const/4 v1, -0x1

    invoke-virtual {p0, v0, p1, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 1843
    return-void
.end method

.method public startAcsWithDelay(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 1846
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 1847
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->getRcsConfVersion(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1849
    .local v1, "version":Ljava/lang/Integer;
    if-nez v1, :cond_0

    .line 1850
    return-void

    .line 1853
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_1

    iget v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRetryCount:I

    if-lez v2, :cond_1

    .line 1854
    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRetryCount:I

    .line 1855
    sget-object v2, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "SSL Handshake failed. delay 5 minutes"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1856
    const/16 v2, 0x10

    const/4 v3, -0x1

    invoke-virtual {p0, v2, p1, v3}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    const-wide/32 v3, 0x493e0

    invoke-virtual {p0, v2, v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1859
    :cond_1
    return-void
.end method

.method public startAutoConfig(ZLandroid/os/Message;I)V
    .locals 3
    .param p1, "forced"    # Z
    .param p2, "onComplete"    # Landroid/os/Message;
    .param p3, "phoneId"    # I

    .line 1127
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startAutoConfig : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",FORCE:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13000003

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1129
    if-nez p2, :cond_0

    .line 1130
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1131
    .local v0, "bundle":Landroid/os/Bundle;
    const-string/jumbo v1, "phoneId"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1132
    const/16 v1, 0xe

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    .line 1134
    .end local v0    # "bundle":Landroid/os/Bundle;
    :cond_0
    if-nez p1, :cond_1

    .line 1135
    const/4 v0, 0x2

    invoke-direct {p0, v0, p2, p3}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    goto :goto_0

    .line 1137
    :cond_1
    const/4 v0, 0x1

    invoke-direct {p0, v0, p2, p3}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    .line 1139
    :goto_0
    return-void
.end method

.method public triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z
    .locals 12
    .param p1, "forceAutoconfig"    # Z
    .param p2, "phoneId"    # I
    .param p3, "regiTaskList"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    .line 983
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "triggerAutoConfig:"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 985
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 986
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    const/4 v1, 0x0

    if-eqz v0, :cond_c

    if-nez p3, :cond_0

    goto/16 :goto_4

    .line 990
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 991
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->hasNoSim()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_b

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->isRcsAvailable(I)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 992
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isAcsCompleted()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->needForceAcs()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 993
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "RCS is enabled, triggering autoconfiguration... forceAutoconfig:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, p2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 995
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    const-string/jumbo v5, "phoneId"

    const/16 v6, 0xe

    if-eqz v3, :cond_8

    .line 996
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 998
    .local v7, "rTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v8

    if-eqz v8, :cond_5

    .line 999
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v8, :cond_2

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/config/ConfigModule;->isWaitAutoconfig(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1000
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "triggerAutoConfig : already autoconfiguration is processing and not get complete notify yet"

    invoke-static {v3, p2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1001
    return v1

    .line 1004
    :cond_2
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v3, :cond_3

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/config/ConfigModule;->isWaitAutoconfig(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1005
    sget-object v1, Lcom/sec/internal/ims/config/ConfigModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v3, "RegisterTask setState: CONFIGURING"

    invoke-virtual {v1, p2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 1006
    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 1008
    :cond_3
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1009
    .local v1, "bundle":Landroid/os/Bundle;
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1010
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->needForceAcs()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1011
    invoke-virtual {p0, v6, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p0, v4, v3, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfig(ZLandroid/os/Message;I)V

    goto :goto_1

    .line 1013
    :cond_4
    invoke-virtual {p0, v6, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p0, p1, v3, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfig(ZLandroid/os/Message;I)V

    .line 1015
    goto :goto_1

    .line 1018
    .end local v1    # "bundle":Landroid/os/Bundle;
    :cond_5
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v8

    .line 1019
    .local v8, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    sget-object v9, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "VoLTE regi state: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, p2, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1020
    if-eqz v8, :cond_6

    .line 1022
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_6

    .line 1023
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v9

    const/16 v10, 0xb

    if-ne v9, v10, :cond_6

    .line 1024
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v9

    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v9, v10, :cond_6

    .line 1025
    sget-object v3, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "MSISDN is null, try to RCS ACS after registered VoLTE"

    invoke-static {v3, p2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1026
    return v1

    .line 1031
    .end local v7    # "rTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    .end local v8    # "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_6
    goto/16 :goto_0

    :cond_7
    :goto_1
    goto :goto_3

    .line 1033
    :cond_8
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 1034
    .local v3, "bundle":Landroid/os/Bundle;
    invoke-virtual {v3, v5, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1035
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/ConfigModule;->isDualSimRcsAutoConfig()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1036
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 1037
    invoke-virtual {p0, v6, v3}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-direct {p0, p2, v5}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfigDualsim(ILandroid/os/Message;)V

    goto :goto_2

    .line 1039
    :cond_9
    invoke-virtual {p0, v6, v3}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {p0, p1, v5, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfig(ZLandroid/os/Message;I)V

    .line 1041
    :goto_2
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->setDualSimRcsAutoConfig(Z)V

    goto :goto_3

    .line 1043
    :cond_a
    invoke-virtual {p0, v6, v3}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, p1, v1, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startAutoConfig(ZLandroid/os/Message;I)V

    .line 1048
    .end local v3    # "bundle":Landroid/os/Bundle;
    :cond_b
    :goto_3
    return v4

    .line 987
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_c
    :goto_4
    return v1
.end method

.method public tryAutoconfiguration(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z
    .locals 9
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2094
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 2095
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mRm:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v1

    .line 2096
    .local v1, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v2

    .line 2097
    .local v2, "config":Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;
    const/4 v3, 0x0

    .line 2098
    .local v3, "forceAcs":Z
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigModule;->mContext:Landroid/content/Context;

    const/4 v5, 0x1

    invoke-static {v4, v5, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v4

    const/4 v6, 0x0

    if-ne v4, v5, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v6

    .line 2100
    .local v4, "isRcsEnabled":Z
    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->getAcsVersion()I

    move-result v7

    const/4 v8, -0x2

    if-ne v7, v8, :cond_1

    if-eqz v4, :cond_1

    .line 2105
    sget-object v7, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "ACS version: -2, IMS RCS switch enabled - set force autoconfig NOW."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2106
    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->clear()V

    .line 2107
    const/4 v3, 0x1

    .line 2110
    :cond_1
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2111
    return v6

    .line 2114
    :cond_2
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->isWaitAutoconfig(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 2115
    sget-object v7, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v8, "autoconfig is not ready"

    invoke-static {v7, v0, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2117
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2118
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v7, v8, :cond_5

    .line 2119
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-virtual {p0, v6, v7, v1}, Lcom/sec/internal/ims/config/ConfigModule;->triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    .line 2120
    return v5

    .line 2123
    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->isRcsDisabled()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEurNonRjil(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 2124
    sget-object v6, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Version & validity == 0. Autoconfiguration will be performed after next reboot"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2125
    return v5

    .line 2127
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-direct {p0, v6}, Lcom/sec/internal/ims/config/ConfigModule;->setStateforTriggeringACS(I)V

    .line 2128
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-virtual {p0, v3, v6, v1}, Lcom/sec/internal/ims/config/ConfigModule;->triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    .line 2129
    return v5

    .line 2133
    :cond_5
    return v6
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;I)V
    .locals 2
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;
    .param p2, "phoneId"    # I

    .line 1151
    iput-object p1, p0, Lcom/sec/internal/ims/config/ConfigModule;->mListener:Lcom/sec/ims/IAutoConfigurationListener;

    .line 1152
    const/4 v0, 0x7

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2}, Lcom/sec/internal/ims/config/ConfigModule;->startConfig(ILandroid/os/Message;I)V

    .line 1153
    return-void
.end method

.method public updateTelephonyCallStatus(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "callStatus"    # I

    .line 926
    sget-object v0, Lcom/sec/internal/ims/config/ConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateTelephonyCallStatus: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 927
    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/sec/internal/ims/config/ConfigModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/ConfigModule;->sendMessage(Landroid/os/Message;)Z

    .line 928
    return-void
.end method
