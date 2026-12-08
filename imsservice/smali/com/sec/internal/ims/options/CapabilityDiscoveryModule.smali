.class public Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "CapabilityDiscoveryModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;,
        Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;,
        Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;,
        Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;
    }
.end annotation


# static fields
.field private static final CONTACT_CHANGED_DELAY:I = 0x1f4

.field private static final EVT_ATTACH_SERVICE_AVAILABILITY_LISTENER:I = 0x32

.field private static final EVT_BOOT_COMPLETED:I = 0xc

.field private static final EVT_CONTACT_CHANGED:I = 0x2

.field private static final EVT_DDS_CHANGED:I = 0xf

.field private static final EVT_DETACH_SERVICE_AVAILABILITY_LISTENER:I = 0x33

.field private static final EVT_EXCHANGE_CAPABILITIES_FOR_VSH:I = 0xe

.field private static final EVT_EXCHANGE_CAPABILITIES_FOR_VSH_DELAY:I = 0x1f4

.field private static final EVT_INITIAL_CAPABILITIES_QUERY:I = 0x3

.field private static final EVT_LAZY_CAPABILITIES_QUERY:I = 0x8

.field private static final EVT_MESSAGEAPP_UPDATED:I = 0x28

.field private static final EVT_NEW_CAPABILITIES_RECEIVED:I = 0x4

.field private static final EVT_NEW_IMS_SETTINGS_AVAILABLE:I = 0x7

.field private static final EVT_OWN_CAPABILITIES_CHANGED:I = 0x9

.field private static final EVT_PERIODIC_POLL_TIMEOUT:I = 0x11

.field private static final EVT_POLL:I = 0x1

.field private static final EVT_REQUEST_CAPABILITIES:I = 0x6

.field private static final EVT_REQUEST_LIST_CAPABILITIES:I = 0x21

.field private static final EVT_RETRY_SYNC_CONTACT:I = 0xd

.field private static final EVT_SEND_RCSC_INFO_TO_HQM:I = 0x10

.field private static final EVT_SET_OWN_CAPABILITIES:I = 0x5

.field private static final EVT_SYNC_CONTACT:I = 0xa

.field private static final EVT_UPDATE_SERVICE_AVAILABILITY_LISTENER:I = 0x34

.field private static final EVT_USER_SWITCHED:I = 0xb

.field private static final EXPECTED_NUMBER_OF_SIM_SLOTS:I = 0x2

.field protected static final INTENT_PERIODIC_POLL_TIMEOUT:Ljava/lang/String; = "com.sec.internal.ims.options.poll_timeout"

.field protected static final INTENT_THROTTLED_RETRY_TIMEOUT:Ljava/lang/String; = "com.sec.internal.ims.options.sub_throttled_timeout"

.field private static final LOG_TAG:Ljava/lang/String; = "CapabilityDiscModule"

.field private static final MAX_LAST_SEEN:J = 0xa8c0L

.field private static final MAX_RETRY_SYNC_CONTACT_COUNT:I = 0xa

.field private static final MINUTE_DENOMINATION:I = 0xea60

.field public static final NAME:Ljava/lang/String;

.field private static final POLL_LIMIT:I = 0x3e8

.field private static final POLL_REMOVE_LIMIT:I = 0x64

.field private static final RETRY_SYNC_CONTACT_DELAY:I = 0x7530

.field private static final SET_OWN_CAPABILTIES_DELAY:I = 0x1f4

.field private static final SET_OWN_CAPABILTIES_DELAY_ON_REG:I = 0x3e8

.field private static final SHORT_NUMBER_DELAY:J = 0x7d0L

.field private static final SHORT_NUMBER_LENGTH:I = 0x8

.field private static final exponentialCapInfoExpiry:[I


# instance fields
.field private forcePollingGuard:Z

.field private isOfflineAddedContact:Z

.field private mActiveCallLists:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;>;"
        }
    .end annotation
.end field

.field private mActiveCallRemoteUri:Lcom/sec/ims/util/ImsUri;

.field private mAvailablePhoneId:I

.field private mBackgroundHandler:Landroid/os/Handler;

.field private mCallNumber:[Ljava/lang/String;

.field final mCapabilitiesMapList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/options/CapabilitiesCache;",
            ">;"
        }
    .end annotation
.end field

.field mCapabilityEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;

.field private mCapabilityModuleOn:Z

.field private mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Lcom/sec/internal/ims/options/CapabilityConfig;",
            ">;"
        }
    .end annotation
.end field

.field mContactList:Lcom/sec/internal/ims/options/ContactCache;

.field private final mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

.field mContext:Landroid/content/Context;

.field mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Lcom/sec/internal/ims/options/ICapabilityExchangeControl;",
            ">;"
        }
    .end annotation
.end field

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mHasVideoOwn:Z

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private mImsRegInfoList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/ImsRegistration;",
            ">;"
        }
    .end annotation
.end field

.field private mInitialQuery:Z

.field protected mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mIsConfigured:Z

.field private mIsConfiguredOnCapability:Z

.field private mIsInCall:Z

.field private mIsNeedUpdateCallState:Z

.field private mLastCapExResult:Lcom/sec/internal/ims/options/CapExResult;

.field private mLastListSubscribeStamp:J

.field private mLastPollTimestamp:J

.field mListenersList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/sec/ims/options/ICapabilityServiceEventListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private mModuleHandler:Landroid/os/Handler;

.field private mNetworkClass:I

.field private mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

.field private mNetworkType:I

.field private mOldFeature:J

.field mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

.field private mOptionsSwitchOnList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mOwnList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/ims/options/Capabilities;",
            ">;"
        }
    .end annotation
.end field

.field private final mPhoneStateListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

.field private final mPollingHistory:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Date;",
            ">;"
        }
    .end annotation
.end field

.field protected mPollingIntent:Landroid/app/PendingIntent;

.field mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

.field private mPresenceSwitchOnList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mRcsProfile:Ljava/lang/String;

.field mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

.field private mRetrySyncContactCount:I

.field private final mServiceAvailabilityEventListenerWrapper:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;

.field mServiceTupleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/ims/presence/ServiceTuple;",
            ">;"
        }
    .end annotation
.end field

.field private mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field protected mThrottledIntent:Landroid/app/PendingIntent;

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field mUrisToRequestList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;>;"
        }
    .end annotation
.end field

.field private mUserLastActive:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 124
    const-class v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 263
    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exponentialCapInfoExpiry:[I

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

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/options/OptionsModule;Lcom/sec/internal/ims/presence/PresenceModule;Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V
    .locals 10
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "option"    # Lcom/sec/internal/ims/options/OptionsModule;
    .param p4, "presence"    # Lcom/sec/internal/ims/presence/PresenceModule;
    .param p5, "rm"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 273
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 128
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "CapabilityDiscModule"

    const/16 v2, 0x64

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 174
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    .line 175
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    .line 177
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    .line 181
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    .line 191
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingIntent:Landroid/app/PendingIntent;

    .line 192
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mThrottledIntent:Landroid/app/PendingIntent;

    .line 194
    new-instance v2, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$2;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$2;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 216
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    .line 219
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    .line 220
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    .line 225
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsSwitchOnList:Ljava/util/Map;

    .line 226
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceSwitchOnList:Ljava/util/Map;

    .line 227
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-boolean v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilityModuleOn:Z

    .line 229
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 230
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceTupleList:Ljava/util/List;

    .line 231
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    .line 232
    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    .line 233
    iput-wide v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastListSubscribeStamp:J

    .line 234
    iput-wide v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    .line 239
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    .line 240
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 242
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mHasVideoOwn:Z

    .line 244
    iput-boolean v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mInitialQuery:Z

    .line 245
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsInCall:Z

    .line 246
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfigured:Z

    .line 247
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfiguredOnCapability:Z

    .line 248
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsNeedUpdateCallState:Z

    .line 249
    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCallNumber:[Ljava/lang/String;

    .line 250
    sget-object v5, Lcom/sec/internal/ims/options/CapExResult;->SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    iput-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastCapExResult:Lcom/sec/internal/ims/options/CapExResult;

    .line 251
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mBackgroundHandler:Landroid/os/Handler;

    .line 252
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mModuleHandler:Landroid/os/Handler;

    .line 253
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    .line 254
    iput v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkClass:I

    .line 255
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iput-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallLists:Ljava/util/Map;

    .line 256
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallRemoteUri:Lcom/sec/ims/util/ImsUri;

    .line 257
    iput v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    .line 258
    iput v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    .line 259
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isOfflineAddedContact:Z

    .line 260
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 262
    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v5, v5

    iput-wide v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOldFeature:J

    .line 266
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    .line 269
    iput v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    .line 275
    iput-object p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    .line 276
    iput-object p5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 277
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v5

    .line 278
    .local v5, "phoneCount":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    if-ge v6, v5, :cond_0

    .line 279
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsSwitchOnList:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceSwitchOnList:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Landroid/os/RemoteCallbackList;

    invoke-direct {v9}, Landroid/os/RemoteCallbackList;-><init>()V

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v9, Lcom/sec/ims/options/Capabilities;

    invoke-direct {v9}, Lcom/sec/ims/options/Capabilities;-><init>()V

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 286
    .end local v6    # "i":I
    :cond_0
    invoke-direct {p0, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->initContactCache(I)V

    .line 288
    iput-object p3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    .line 289
    iput-object p4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    .line 290
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v3, p0}, Lcom/sec/internal/ims/presence/PresenceModule;->setParentModule(Lcom/sec/internal/ims/ServiceModuleBase;)V

    .line 292
    new-instance v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;

    invoke-direct {v3, p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;)V

    iput-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilityEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;

    .line 294
    new-instance v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    iput-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceAvailabilityEventListenerWrapper:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;

    .line 298
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    sget-object v6, Lcom/sec/internal/ims/im/ImModule;->NAME:Ljava/lang/String;

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/ImModule;

    iput-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 299
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v3

    const-string v6, "Shall not happen! Wrong order of modules instantiation in ServiceModuleManager"

    if-eqz v3, :cond_1

    .line 300
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    if-nez v3, :cond_3

    .line 301
    invoke-static {v1, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 306
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    if-eqz v3, :cond_2

    move v4, v2

    :cond_2
    invoke-static {v4, v6}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 311
    :cond_3
    :goto_1
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 312
    .local v3, "filter":Landroid/content/IntentFilter;
    const-string v4, "com.sec.internal.ims.options.poll_timeout"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 313
    const-string v4, "com.sec.internal.ims.options.sub_throttled_timeout"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 314
    sget-object v4, Lcom/sec/ims/extensions/Extensions$Intent;->ACTION_USER_SWITCHED:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 315
    const-string v4, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 316
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v4, v6, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 318
    new-instance v4, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    invoke-direct {v4, p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;)V

    iput-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPhoneStateListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    .line 319
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string/jumbo v6, "phone"

    invoke-virtual {v4, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/TelephonyManager;

    iput-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 320
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPhoneStateListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$PhoneStateLisetnerForCapability;

    const/16 v7, 0x60

    invoke-virtual {v4, v6, v7}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 323
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-nez v4, :cond_4

    .line 324
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v4

    sget-object v6, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 325
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/options/ContactCache;->setUriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)V

    .line 328
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v4

    if-le v4, v2, :cond_5

    .line 329
    const/16 v2, 0xf

    invoke-static {p0, v2, v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->registerForDDSChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 332
    :cond_5
    new-instance v2, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v4

    invoke-direct {v2, v4, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 333
    new-instance v2, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v4

    invoke-direct {v2, v4, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 334
    const-string v0, "created."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    return-void
.end method

.method private _syncContact(Lcom/sec/internal/ims/util/Mno;)V
    .locals 3
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 3441
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    if-nez v0, :cond_0

    .line 3442
    const-string v0, "_syncContact: MnoStrategy is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3445
    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 3446
    return-void

    .line 3449
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-nez v0, :cond_1

    .line 3450
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 3451
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/options/ContactCache;->setUriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)V

    .line 3453
    :cond_1
    const-string v0, "_syncContact: initial startContactSync"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3454
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/ContactCache;->setMno(Lcom/sec/internal/ims/util/Mno;)V

    .line 3456
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->getContactProviderStatus()I

    move-result v0

    .line 3457
    .local v0, "contactProviderStatus":I
    if-ltz v0, :cond_2

    .line 3458
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/ContactCache;->sendMessageContactSync()V

    goto :goto_0

    .line 3460
    :cond_2
    const-string v2, "_syncContact: contactProvider is not yet ready"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3461
    const v1, 0x12010008

    const-string v2, "N,CP:NOTREADY"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3463
    :goto_0
    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # I

    .line 123
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onImsSettingsUpdate(I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->stopPollingTimer()V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isCapabilityDiscoveryDisabled()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;J)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # J

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->savePollTimestamp(J)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-wide v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    return-wide v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;J)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # J

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->saveUserLastActiveTimeStamp(J)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->deregisterSimCardEventListener()V

    return-void
.end method

.method static synthetic access$1902(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Z

    .line 123
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfiguredOnCapability:Z

    return p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    return v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallLists:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # I

    .line 123
    iput p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    return p1
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    return v0
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;JLjava/util/Set;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # J
    .param p3, "x2"    # Ljava/util/Set;

    .line 123
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Ljava/util/List;
    .param p2, "x2"    # Ljava/lang/String;

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCall(Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCallNumber:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/lang/String;JILjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # J
    .param p4, "x3"    # I
    .param p5, "x4"    # Ljava/lang/String;

    .line 123
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilities(Ljava/lang/String;JILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallRemoteUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method static synthetic access$2602(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Lcom/sec/ims/util/ImsUri;

    .line 123
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallRemoteUri:Lcom/sec/ims/util/ImsUri;

    return-object p1
.end method

.method static synthetic access$2702(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Z

    .line 123
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsNeedUpdateCallState:Z

    return p1
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    return-object v0
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/SimpleEventLog;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-object v0
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/UriGenerator;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    return-object v0
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "x2"    # I

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;ZI)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "x2"    # Z
    .param p3, "x3"    # I

    .line 123
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updatePollList(Lcom/sec/ims/util/ImsUri;ZI)Z

    move-result v0

    return v0
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isOfflineAddedContact:Z

    return v0
.end method

.method static synthetic access$3502(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Z

    .line 123
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isOfflineAddedContact:Z

    return p1
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/Date;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Ljava/util/Date;
    .param p2, "x2"    # I

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isPollingInProgress(Ljava/util/Date;I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # I

    .line 123
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getDelayTimeToPoll(I)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/options/Capabilities;JI)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "x2"    # J
    .param p4, "x3"    # I

    .line 123
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateExpCapInfoExpiry(Lcom/sec/ims/options/Capabilities;JI)I

    move-result v0

    return v0
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/List;JLjava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Ljava/util/List;
    .param p2, "x2"    # J
    .param p4, "x3"    # Ljava/lang/String;
    .param p5, "x4"    # I
    .param p6, "x5"    # Ljava/lang/String;

    .line 123
    invoke-direct/range {p0 .. p6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->prepareResponse(Ljava/util/List;JLjava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # I

    .line 123
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->loadConfig(I)V

    return-void
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # I

    .line 123
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->startPollingTimer(I)V

    return-void
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;II)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 123
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyEABServiceAdvertiseResult(II)V

    return-void
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsInCall:Z

    return v0
.end method

.method static synthetic access$4202(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Z

    .line 123
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsInCall:Z

    return p1
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$4400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$4600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$4700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$4900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    return v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isCheckRcsSwitch()Z

    move-result v0

    return v0
.end method

.method static synthetic access$5200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/im/ImModule;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->syncContact()V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$802(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 123
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .param p1, "x1"    # I

    .line 123
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->loadThirdPartyServiceTuples(I)V

    return-void
.end method

.method private blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "phoneId"    # I

    .line 3583
    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    if-ne v0, v1, :cond_2

    .line 3584
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/options/Capabilities;

    .line 3585
    .local v1, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3586
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3587
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getPhoneId()I

    move-result v2

    if-ne p2, v2, :cond_1

    .line 3588
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "blockOptionsToOwnUri: Block for sending OPTIONS to own number "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3589
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3588
    const-string v2, "CapabilityDiscModule"

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3590
    const/4 v0, 0x1

    return v0

    .line 3592
    .end local v1    # "ownCap":Lcom/sec/ims/options/Capabilities;
    :cond_1
    goto :goto_0

    .line 3594
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private checkModuleReady()Z
    .locals 1

    .line 3485
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v0

    return v0
.end method

.method private checkModuleReady(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 3489
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "CapabilityDiscModule"

    if-nez v0, :cond_0

    .line 3490
    const-string v0, "checkModuleReady: module is disabled"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3491
    return v1

    .line 3494
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-nez v0, :cond_1

    .line 3495
    const-string v0, "checkModuleReady: uriGenerator is null"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3496
    return v1

    .line 3499
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-nez v0, :cond_2

    .line 3500
    const-string v0, "checkModuleReady: MnoStrategy is null"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3501
    return v1

    .line 3504
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    .line 3505
    const-string v0, "checkModuleReady: config is null"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3506
    return v1

    .line 3509
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_4

    .line 3510
    const-string v0, "checkModuleReady: mConfig.isAvailable == false"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3511
    return v1

    .line 3514
    :cond_4
    const/4 v0, 0x1

    return v0
.end method

.method private copyToOwnCapabilities(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/options/Capabilities;
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "number"    # Ljava/lang/String;

    .line 1795
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 1796
    .local v0, "own":Lcom/sec/ims/options/Capabilities;
    if-eqz v0, :cond_0

    .line 1797
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v1

    .line 1798
    .local v1, "ownFeatures":J
    invoke-virtual {v0, p1}, Lcom/sec/ims/options/Capabilities;->setUri(Lcom/sec/ims/util/ImsUri;)V

    .line 1799
    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->setAvailableFeatures(J)V

    .line 1800
    invoke-virtual {v0, p2}, Lcom/sec/ims/options/Capabilities;->setNumber(Ljava/lang/String;)V

    .line 1802
    .end local v1    # "ownFeatures":J
    :cond_0
    return-object v0
.end method

.method private ddsChangedCheckRcsSwitch()V
    .locals 3

    .line 1875
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 1876
    .local v0, "phoneId":I
    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    if-ne v1, v0, :cond_0

    .line 1877
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Current default phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CapabilityDiscModule"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1878
    return-void

    .line 1880
    :cond_0
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    .line 1881
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    .line 1882
    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    .line 1884
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isCheckRcsSwitch()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->stop()V

    goto :goto_0

    .line 1886
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->start()V

    .line 1888
    :cond_3
    :goto_0
    return-void
.end method

.method private deleteNonRcsDataFromContactDB(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3937
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "deleteNonRcsDataFromContactDB"

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 3938
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->deleteNonRcsDataFromContactDB()V

    .line 3939
    return-void
.end method

.method private deregisterSimCardEventListener()V
    .locals 4

    .line 3975
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    if-eqz v0, :cond_2

    .line 3976
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3977
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 3978
    .local v0, "mSimManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 3979
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->deRegisterSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 3980
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 3981
    .end local v0    # "mSimManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    :cond_0
    goto :goto_1

    .line 3982
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 3983
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->deRegisterSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 3986
    .end local v0    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_2
    :goto_1
    return-void
.end method

.method private exchangeCapabilities(Ljava/lang/String;JILjava/lang/String;)V
    .locals 17
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "myFeatures"    # J
    .param p4, "phoneId"    # I
    .param p5, "extFeature"    # Ljava/lang/String;

    .line 1807
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    const/4 v2, 0x1

    move-object/from16 v3, p1

    invoke-virtual {v1, v3, v2}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1808
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    const-string v2, "CapabilityDiscModule"

    if-nez v1, :cond_0

    .line 1809
    const-string v4, "getCapabilities: uri is null"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1810
    return-void

    .line 1812
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "exchangeCapabilities: myFeatures = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p3}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1814
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    move-wide/from16 v4, p2

    move/from16 v14, p4

    goto :goto_0

    .line 1819
    :cond_1
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v13

    .line 1820
    .local v13, "imsHandle":I
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v4, v13}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isSuspended(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1821
    const-string v4, "cannot exchange capabilities. currently in suspend"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1822
    return-void

    .line 1825
    :cond_2
    move-wide/from16 v4, p2

    move/from16 v14, p4

    invoke-direct {v0, v14, v4, v5, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterInCallFeatures(IJLcom/sec/ims/util/ImsUri;)J

    move-result-wide v15

    .line 1827
    .end local p2    # "myFeatures":J
    .local v15, "myFeatures":J
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    const/4 v6, 0x0

    sget-object v7, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v8, 0x1

    move-object v5, v1

    move-wide v9, v15

    move/from16 v11, p4

    move-object/from16 v12, p5

    invoke-virtual/range {v4 .. v12}, Lcom/sec/internal/ims/options/OptionsModule;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZJILjava/lang/String;)Z

    .line 1829
    return-void

    .line 1814
    .end local v13    # "imsHandle":I
    .end local v15    # "myFeatures":J
    .restart local p2    # "myFeatures":J
    :cond_3
    move-wide/from16 v4, p2

    move/from16 v14, p4

    .line 1815
    :goto_0
    const-string v6, "exchangeCapabilities: mRegMan or mImsRegInfo is null"

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1816
    return-void
.end method

.method public static extractMsisdnFromUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "uri"    # Ljava/lang/String;

    .line 339
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 340
    const-string v0, "CapabilityDiscModule"

    const-string v1, "extractMsisdnFromUri uri is empty"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    const-string v0, ""

    return-object v0

    .line 345
    :cond_0
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 346
    .local v0, "prefixIndex":I
    move-object v1, p0

    .line 347
    .local v1, "removedPrefix":Ljava/lang/String;
    if-ltz v0, :cond_1

    .line 348
    add-int/lit8 v0, v0, 0x1

    .line 349
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 351
    :cond_1
    move-object v2, v1

    .line 353
    .local v2, "trimmed":Ljava/lang/String;
    const-string v3, "@"

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 354
    .local v3, "domainIndex":I
    if-ltz v3, :cond_2

    .line 355
    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 357
    :cond_2
    return-object v2
.end method

.method private fillPollingList(IZ)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "addAll"    # Z

    .line 2840
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;

    invoke-direct {v1, p0, p1, p2}, Lcom/sec/internal/ims/options/-$$Lambda$CapabilityDiscoveryModule$0SreSntdIH53T9nXSNXwsXQUtm4;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;IZ)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2863
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2864
    return-void
.end method

.method private filterEnrichedCallFeatures(IJ)J
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "features"    # J

    .line 3229
    const-string v0, "CapabilityDiscModule"

    const-string v1, "filterEnrichedCallFeatures: disable CallComposer, PostCall, ISH, VSH, ShareMap and ShareSketch"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3230
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    not-int v0, v0

    int-to-long v0, v0

    and-long/2addr v0, p2

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    not-int v2, v2

    int-to-long v2, v2

    and-long/2addr v0, v2

    sget-wide v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    not-long v2, v2

    and-long/2addr v0, v2

    sget-wide v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    not-long v2, v2

    and-long/2addr v0, v2

    sget-wide v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_CALL_COMPOSER:J

    not-long v2, v2

    and-long/2addr v0, v2

    sget-wide v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_POST_CALL:J

    not-long v2, v2

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private filterFeaturesWithCallState(IJ)J
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "features"    # J

    .line 3218
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsInCall:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCallNumber:[Ljava/lang/String;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 3225
    :cond_0
    return-wide p2

    .line 3219
    :cond_1
    :goto_0
    const-string v0, "CapabilityDiscModule"

    const-string v1, "filterFeaturesWithCallState: disable ISH, VSH, ShareMap and ShareSketch"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3220
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    not-int v0, v0

    int-to-long v0, v0

    and-long/2addr v0, p2

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    not-int v2, v2

    int-to-long v2, v2

    and-long/2addr v0, v2

    sget-wide v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    not-long v2, v2

    and-long/2addr v0, v2

    sget-wide v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    not-long v2, v2

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private filterFeaturesWithService(JLjava/util/Set;)J
    .locals 8
    .param p1, "features"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)J"
        }
    .end annotation

    .line 3129
    .local p3, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-wide/16 v0, 0x0

    .line 3131
    .local v0, "mask":J
    if-nez p3, :cond_0

    .line 3132
    return-wide p1

    .line 3135
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "filterFeaturesWithService: features="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " services="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CapabilityDiscModule"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3137
    const-string v2, "mmtel"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 3138
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isServiceAvailable()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 3139
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL:I

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL:I

    or-int/2addr v3, v4

    int-to-long v3, v3

    or-long/2addr v0, v3

    .line 3142
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 3143
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const-string v4, "mmtel-video"

    invoke-interface {p3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 3144
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isServiceAvailable()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 3145
    :cond_2
    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_VIDEO:I

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL_VIDEO:I

    or-int/2addr v4, v5

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_IPCALL_VIDEO_ONLY:I

    or-int/2addr v4, v5

    int-to-long v4, v4

    or-long/2addr v0, v4

    .line 3149
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isServiceAvailable()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 3150
    const-string v2, "mmtel-call-composer"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 3151
    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_CALL_COMPOSER:J

    or-long/2addr v0, v4

    .line 3154
    :cond_4
    const-string v2, "im"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 3155
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    or-int/2addr v2, v4

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_INTEGRATED_MSG:I

    or-int/2addr v2, v4

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    or-int/2addr v2, v4

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_STICKER:I

    or-int/2addr v2, v4

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 3161
    :cond_5
    const-string v2, "ft"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 3162
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_STORE:I

    or-int/2addr v2, v4

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_THUMBNAIL:I

    or-int/2addr v2, v4

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_VIA_SMS:I

    or-int/2addr v2, v4

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 3166
    :cond_6
    const-string/jumbo v2, "slm"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 3167
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_STANDALONE_MSG:I

    int-to-long v4, v2

    sget-wide v6, Lcom/sec/ims/options/Capabilities;->FEATURE_PUBLIC_MSG:J

    or-long/2addr v4, v6

    or-long/2addr v0, v4

    .line 3170
    :cond_7
    const-string v2, "lastseen"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 3171
    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_LAST_SEEN_ACTIVE:J

    or-long/2addr v0, v4

    .line 3174
    :cond_8
    const-string v2, "ft_http"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 3175
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_VIA_SMS:I

    or-int/2addr v2, v4

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 3178
    :cond_9
    const-string v2, "is"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 3179
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 3182
    :cond_a
    const-string/jumbo v2, "vs"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 3183
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 3186
    :cond_b
    const-string/jumbo v2, "presence"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 3187
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_PRESENCE_DISCOVERY:I

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_SOCIAL_PRESENCE:I

    or-int/2addr v2, v4

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 3191
    :cond_c
    const-string v2, "gls"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 3192
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PULL:I

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PULL_FT:I

    or-int/2addr v2, v4

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PUSH:I

    or-int/2addr v2, v4

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_GEO_VIA_SMS:I

    or-int/2addr v2, v4

    int-to-long v4, v2

    or-long/2addr v0, v4

    .line 3198
    :cond_d
    const-string v2, "ec"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 3199
    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_CALL_COMPOSER:J

    sget-wide v6, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    or-long/2addr v4, v6

    sget-wide v6, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    or-long/2addr v4, v6

    sget-wide v6, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_POST_CALL:J

    or-long/2addr v4, v6

    or-long/2addr v0, v4

    .line 3205
    :cond_e
    const-string v2, "chatbot-communication"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 3206
    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_COMMUNICATION:J

    or-long/2addr v0, v4

    .line 3207
    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_STANDALONE_MSG:J

    or-long/2addr v0, v4

    .line 3208
    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_EXTENDED_MSG:J

    or-long/2addr v0, v4

    .line 3211
    :cond_f
    const-string/jumbo v2, "plug-in"

    invoke-interface {p3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 3212
    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_PLUG_IN:J

    or-long/2addr v0, v4

    .line 3214
    :cond_10
    and-long v4, p1, v0

    return-wide v4
.end method

.method private filterInCallFeatures(IJLcom/sec/ims/util/ImsUri;)J
    .locals 10
    .param p1, "phoneId"    # I
    .param p2, "features"    # J
    .param p4, "requestUri"    # Lcom/sec/ims/util/ImsUri;

    .line 3247
    const-string v0, "CapabilityDiscModule"

    if-nez p4, :cond_0

    .line 3248
    const-string v1, "Request URI is null, return existing availFeatures"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3249
    return-wide p2

    .line 3251
    :cond_0
    invoke-virtual {p4}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v1

    .line 3252
    .local v1, "requestMsisdn":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "request uri["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3253
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] mCallNumber["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCallNumber:[Ljava/lang/String;

    aget-object v3, v3, p1

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3252
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3256
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCallNumber:[Ljava/lang/String;

    aget-object v2, v2, p1

    const-string v4, ", remove incall features"

    const-string/jumbo v5, "we\'re not in call with "

    if-nez v2, :cond_1

    .line 3257
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3259
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    not-int v0, v0

    int-to-long v2, v0

    and-long/2addr v2, p2

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    not-int v0, v0

    int-to-long v4, v0

    and-long/2addr v2, v4

    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    not-long v4, v4

    and-long/2addr v2, v4

    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    not-long v4, v4

    and-long/2addr v2, v4

    return-wide v2

    .line 3264
    :cond_1
    const/4 v2, 0x0

    .line 3265
    .local v2, "normalizedReqUri":Lcom/sec/ims/util/ImsUri;
    const/4 v6, 0x0

    .line 3266
    .local v6, "normalizedCallNumber":Lcom/sec/ims/util/ImsUri;
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-eqz v7, :cond_2

    .line 3267
    const/4 v8, 0x1

    invoke-virtual {v7, v1, v8}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 3268
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v9, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCallNumber:[Ljava/lang/String;

    aget-object v9, v9, p1

    invoke-virtual {v7, v9, v8}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 3270
    :cond_2
    if-eqz v2, :cond_3

    move-object v7, v2

    goto :goto_0

    :cond_3
    move-object v7, p4

    :goto_0
    move-object v2, v7

    .line 3271
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "normalizedReqUri["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3272
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "] normalizedCallNumber["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3271
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3275
    invoke-virtual {v2, v6}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 3276
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3278
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    not-int v0, v0

    int-to-long v3, v0

    and-long/2addr v3, p2

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    not-int v0, v0

    int-to-long v7, v0

    and-long/2addr v3, v7

    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    not-long v7, v7

    and-long/2addr v3, v7

    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    not-long v7, v7

    and-long/2addr v3, v7

    return-wide v3

    .line 3282
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "we\'re in call with "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", don\'t change incall features"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3283
    return-wide p2
.end method

.method private filterServicesWithReg(I)Ljava/util/Set;
    .locals 10
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2168
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2169
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 2170
    .local v0, "imsProfile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v1

    .line 2171
    .local v1, "imsHandle":I
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v2

    .line 2172
    .local v2, "regiServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetwork(I)I

    move-result v3

    .line 2173
    .local v3, "network":I
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 2174
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2175
    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    .line 2177
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/4 v6, 0x0

    invoke-interface {v5, v0, v3, v6, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v5

    .line 2180
    .local v5, "profileServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 2181
    .local v6, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v5, :cond_2

    .line 2182
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 2183
    .local v8, "svc":Ljava/lang/String;
    invoke-interface {v5, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 2184
    invoke-interface {v6, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2186
    .end local v8    # "svc":Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 2191
    :cond_2
    return-object v6

    .line 2193
    .end local v0    # "imsProfile":Lcom/sec/ims/settings/ImsProfile;
    .end local v1    # "imsHandle":I
    .end local v2    # "regiServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v3    # "network":I
    .end local v4    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v5    # "profileServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private forcePoll(ZI)V
    .locals 3
    .param p1, "isPeriodic"    # Z
    .param p2, "phoneId"    # I

    .line 2656
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "forcePoll forcePollingGuard = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2657
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CapabilityDiscModule<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ">: forcePoll forcePollingGuard = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 2658
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    if-nez v0, :cond_0

    .line 2659
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    .line 2660
    invoke-direct {p0, p2, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->fillPollingList(IZ)V

    .line 2661
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->poll(ZI)V

    .line 2663
    :cond_0
    return-void
.end method

.method private getCall(Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .locals 3
    .param p2, "number"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;"
        }
    .end annotation

    .line 1161
    .local p1, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1162
    .local v1, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v2, v1, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-static {v2, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1163
    return-object v1

    .line 1165
    .end local v1    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_0
    goto :goto_0

    .line 1166
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I
    .locals 5
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "phoneId"    # I

    .line 3598
    const/4 v0, 0x0

    .line 3599
    .local v0, "capInfoExpiry":I
    if-eqz p1, :cond_0

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    invoke-virtual {p1, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3601
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getNonRCScapInfoExpiry()I

    move-result v0

    goto :goto_0

    .line 3603
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapInfoExpiry()I

    move-result v0

    .line 3605
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getIsSupportExpCapInfoExpiry()Z

    move-result v1

    .line 3606
    .local v1, "isSupportExpCapInfoExpiry":Z
    if-eqz p1, :cond_2

    if-eqz v1, :cond_2

    .line 3607
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getExpCapInfoExpiry()I

    move-result v2

    .line 3608
    .local v2, "expCapInfoExpiry":I
    if-ge v2, v0, :cond_2

    .line 3609
    if-lez v2, :cond_1

    .line 3610
    move v0, v2

    goto :goto_0

    .line 3612
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exponentialCapInfoExpiry:[I

    const/4 v4, 0x0

    aget v0, v3, v4

    .line 3617
    .end local v1    # "isSupportExpCapInfoExpiry":Z
    .end local v2    # "expCapInfoExpiry":I
    :cond_2
    :goto_0
    return v0
.end method

.method private getDelayTimeToPoll(I)J
    .locals 10
    .param p1, "phoneId"    # I

    .line 2563
    iget-wide v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastListSubscribeStamp:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    .line 2564
    return-wide v1

    .line 2566
    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 2567
    .local v0, "current":Ljava/util/Date;
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 2568
    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollListSubExpiry()I

    move-result v4

    int-to-long v4, v4

    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getThrottledDelay(J)J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    .line 2570
    .local v3, "throttle":J
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastListSubscribeStamp:J

    sub-long/2addr v5, v7

    sub-long v5, v3, v5

    .line 2571
    .local v5, "delay":J
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getDelayTimeToPoll: delay = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ", mLastListSubscribeStamp = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastListSubscribeStamp:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "CapabilityDiscModule"

    invoke-static {v8, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2573
    cmp-long v7, v5, v1

    if-lez v7, :cond_1

    move-wide v1, v5

    :cond_1
    return-wide v1
.end method

.method private initContactCache(I)V
    .locals 6
    .param p1, "phoneCount"    # I

    .line 3942
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    monitor-enter v0

    .line 3943
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, p1, :cond_0

    .line 3944
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/options/CapabilitiesCache;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-direct {v4, v5, v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;-><init>(Landroid/content/Context;I)V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3943
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 3946
    .end local v1    # "i":I
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/options/ContactCache;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/options/ContactCache;-><init>(Landroid/content/Context;Ljava/util/Map;)V

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    .line 3947
    monitor-exit v0

    .line 3948
    return-void

    .line 3947
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private isAllowedPrefixesUri(Lcom/sec/ims/util/ImsUri;I)Z
    .locals 7
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "phoneId"    # I

    .line 2465
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2466
    return v1

    .line 2469
    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v2

    sget-object v3, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v2, v3, :cond_1

    .line 2470
    invoke-static {p1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    .line 2471
    return v0

    .line 2474
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapAllowedPrefixes()Ljava/util/Set;

    move-result-object v2

    .line 2475
    .local v2, "prefixPatterns":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/regex/Pattern;>;"
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 2476
    invoke-static {p1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v3

    .line 2477
    .local v3, "msdn":Ljava/lang/String;
    if-nez v3, :cond_2

    .line 2478
    return v1

    .line 2480
    :cond_2
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/regex/Pattern;

    .line 2481
    .local v5, "prefix":Ljava/util/regex/Pattern;
    invoke-virtual {v5, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 2482
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isAllowedPrefixesUri: prefix = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2483
    invoke-virtual {v5}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", msdn = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2482
    const-string v4, "CapabilityDiscModule"

    invoke-static {v4, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2484
    return v0

    .line 2486
    .end local v5    # "prefix":Ljava/util/regex/Pattern;
    :cond_3
    goto :goto_0

    .line 2487
    :cond_4
    return v1

    .line 2489
    .end local v3    # "msdn":Ljava/lang/String;
    :cond_5
    return v0
.end method

.method private isCapabilityCacheEmpty(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 2577
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getCapabilities()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/options/Capabilities;

    .line 2578
    .local v1, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 2580
    goto :goto_0

    .line 2582
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 2584
    .end local v1    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private isCapabilityDiscoveryDisabled()Z
    .locals 1

    .line 2867
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isCapabilityDiscoveryDisabled(I)Z

    move-result v0

    return v0
.end method

.method private isCapabilityDiscoveryDisabled(I)Z
    .locals 5
    .param p1, "phoneId"    # I

    .line 2871
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "options"

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 2873
    .local v0, "isOptionsEnabled":Z
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string/jumbo v4, "presence"

    invoke-static {v3, v4, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v2, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v1

    .line 2875
    .local v3, "isPresenceEnabled":Z
    :goto_1
    if-nez v0, :cond_2

    if-nez v3, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method private isCheckRcsSwitch()Z
    .locals 6

    .line 1891
    const/4 v0, 0x0

    .line 1892
    .local v0, "rcsSwitchOn":Z
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 1893
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    nop

    .line 1894
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v4

    .line 1893
    const-string/jumbo v5, "rcs"

    invoke-static {v3, v5, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 1894
    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    or-int/2addr v0, v4

    .line 1895
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isCheckRcsSwitch: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "CapabilityDiscModule"

    invoke-static {v5, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1896
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 1898
    :cond_1
    return v0
.end method

.method private isPollingInProgress(Ljava/util/Date;I)Z
    .locals 10
    .param p1, "current"    # Ljava/util/Date;
    .param p2, "phoneId"    # I

    .line 2539
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "CapabilityDiscModule"

    if-nez v0, :cond_0

    .line 2540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isPollingInProgress: mConfig for phoneId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " is null"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2541
    return v1

    .line 2543
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->isPollingPeriodUpdated()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2544
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->resetPollingPeriodUpdated()V

    .line 2545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isPollingPeriodUpdated: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/CapabilityConfig;->isPollingPeriodUpdated()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2546
    return v1

    .line 2549
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mThrottledIntent:Landroid/app/PendingIntent;

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 2550
    const-string v0, "isPollingInProgress: subscribe throttle in progress"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2551
    return v3

    .line 2554
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Date;

    .line 2555
    .local v2, "pollDate":Ljava/util/Date;
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sub-long/2addr v4, v6

    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollListSubExpiry()I

    move-result v6

    int-to-long v6, v6

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    cmp-long v4, v4, v6

    if-gez v4, :cond_3

    .line 2556
    return v3

    .line 2558
    .end local v2    # "pollDate":Ljava/util/Date;
    :cond_3
    goto :goto_0

    .line 2559
    :cond_4
    return v1
.end method

.method private isRegistrationSupported(Lcom/sec/ims/ImsRegistration;)Z
    .locals 4
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 668
    const-string/jumbo v0, "presence"

    invoke-virtual {p1, v0}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "CapabilityDiscModule"

    if-nez v0, :cond_0

    .line 669
    const-string/jumbo v0, "options"

    invoke-virtual {p1, v0}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 670
    const-string v0, "isRegistrationSupported: there is no presence and options in service list"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    return v1

    .line 675
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-nez v0, :cond_1

    .line 676
    const-string v0, "isRegistrationSupported: getRcsStrategy is null"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    return v1

    .line 680
    :cond_1
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 681
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkImsiBasedRegi(Lcom/sec/ims/ImsRegistration;)Z

    move-result v0

    .line 682
    .local v0, "isImsiBasedRegi":Z
    if-eqz v0, :cond_2

    .line 683
    const-string v3, "isRegistrationSupported: isImsiBasedRegi is true"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 684
    return v1

    .line 687
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method private isServiceAvailable()Z
    .locals 5

    .line 3104
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 3105
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 3106
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    const/16 v4, 0xd

    if-ne v1, v2, :cond_0

    .line 3108
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    if-eqz v2, :cond_1

    iget v2, v2, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-eq v2, v4, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    iget v2, v2, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    const/16 v4, 0x12

    if-eq v2, v4, :cond_1

    .line 3115
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v2

    if-nez v2, :cond_1

    .line 3116
    return v3

    .line 3119
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3120
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    if-eqz v2, :cond_1

    iget v2, v2, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-eq v2, v4, :cond_1

    .line 3122
    return v3

    .line 3125
    :cond_1
    const/4 v2, 0x1

    return v2
.end method

.method private isServiceRegistered(Ljava/lang/String;)Z
    .locals 3
    .param p1, "service"    # Ljava/lang/String;

    .line 3861
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 3862
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/ImsRegistration;

    .line 3863
    .local v0, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isServiceRegistered: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CapabilityDiscModule"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3864
    invoke-virtual {v0, p1}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 3866
    .end local v0    # "imsRegistration":Lcom/sec/ims/ImsRegistration;
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private loadCapabilityStorage()V
    .locals 4

    .line 3951
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    monitor-enter v0

    .line 3952
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 3953
    .local v2, "phoneId":Ljava/lang/Integer;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/CapabilitiesCache;->loadCapabilityStorage()V

    .line 3954
    .end local v2    # "phoneId":Ljava/lang/Integer;
    goto :goto_0

    .line 3955
    :cond_0
    monitor-exit v0

    .line 3956
    return-void

    .line 3955
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private loadConfig(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 511
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 512
    const-string v0, "CapabilityDiscModule"

    const-string v1, "Config not ready"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 513
    return-void

    .line 515
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->load()V

    .line 516
    return-void
.end method

.method private loadPollTimestamp()J
    .locals 8

    .line 3356
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v1, "capdiscovery"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3357
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-wide/16 v1, 0x0

    const-string/jumbo v3, "pollTimestamp"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 3358
    .local v3, "lastPollTimestamp":J
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    .line 3359
    .local v5, "current":Ljava/util/Date;
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    cmp-long v6, v3, v6

    if-lez v6, :cond_0

    .line 3360
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "loadPollTimestamp: abnormal case, clear lastPollTime "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " to 0"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "CapabilityDiscModule"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3362
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->savePollTimestamp(J)V

    .line 3363
    return-wide v1

    .line 3365
    :cond_0
    return-wide v3
.end method

.method private loadThirdPartyServiceTuples(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3553
    const-string v0, "CapabilityDiscModule"

    const-string v1, "loadThirdPartyServiceTuples"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3554
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    if-ne v0, v1, :cond_0

    .line 3555
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceTupleList:Ljava/util/List;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->loadThirdPartyServiceTuples(Ljava/util/List;)V

    .line 3557
    :cond_0
    return-void
.end method

.method private loadUserLastActiveTimeStamp()J
    .locals 4

    .line 3369
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v1, "capdiscovery"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3370
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v1, "CapabilityDiscModule"

    const-string v2, "load last seen active"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3371
    const-string v1, "lastseenactive"

    const-wide/16 v2, -0x1

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    return-wide v1
.end method

.method private notifyEABServiceAdvertiseResult(II)V
    .locals 5
    .param p1, "errorCode"    # I
    .param p2, "phoneId"    # I

    .line 3560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyEABServiceAdvertiseResult: error["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3561
    const/4 v0, 0x0

    .line 3562
    .local v0, "listener":Lcom/sec/ims/options/ICapabilityServiceEventListener;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    .line 3563
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/RemoteCallbackList;

    .line 3565
    .local v1, "eventListener":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/options/ICapabilityServiceEventListener;>;"
    :try_start_0
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    .line 3566
    .local v2, "length":I
    const/4 v3, 0x0

    .local v3, "index":I
    :goto_0
    if-ge v3, v2, :cond_0

    .line 3567
    invoke-virtual {v1, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/options/ICapabilityServiceEventListener;

    move-object v0, v4

    .line 3569
    invoke-interface {v0, p1}, Lcom/sec/ims/options/ICapabilityServiceEventListener;->onCapabilityAndAvailabilityPublished(I)V

    .line 3566
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 3571
    .end local v3    # "index":I
    :cond_0
    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v2    # "length":I
    goto :goto_1

    .line 3576
    :catch_0
    move-exception v2

    .line 3577
    .local v2, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v2}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_2

    .line 3574
    .end local v2    # "e":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v2

    .line 3575
    .local v2, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NullPointerException;
    goto :goto_1

    .line 3572
    :catch_2
    move-exception v2

    .line 3573
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 3578
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    nop

    .line 3579
    :goto_2
    return-void
.end method

.method private onBootCompleted()V
    .locals 4

    .line 3890
    const-string v0, ""

    const-string/jumbo v1, "ro.crypto.type"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3891
    .local v1, "cryptoType":Ljava/lang/String;
    const-string/jumbo v2, "vold.decrypt"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3894
    .local v0, "voldDecrypt":Ljava/lang/String;
    const-string v2, "block"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "CapabilityDiscModule"

    if-eqz v2, :cond_0

    .line 3896
    const-string/jumbo v2, "trigger_restart_framework"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 3897
    const-string v2, "onBootCompleted: not required sync contact in lock state"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3898
    const v2, 0x1201000a

    const-string v3, "N,LOCKED"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3899
    return-void

    .line 3903
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isCheckRcsSwitch()Z

    move-result v2

    if-nez v2, :cond_1

    .line 3904
    const-string v2, "onBootCompleted : rcs switch is disabled"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3905
    return-void

    .line 3908
    :cond_1
    const-string v2, "onBootCompleted: try sync contact"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3909
    const/4 v2, 0x0

    iput v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    .line 3910
    const/16 v2, 0xd

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 3911
    return-void
.end method

.method private onContactChanged(Z)V
    .locals 3
    .param p1, "initial"    # Z

    .line 2229
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    const-string v1, "CapabilityDiscModule"

    if-nez v0, :cond_0

    .line 2230
    const-string v0, "onContactChanged: mUriGenerator is null"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2231
    return-void

    .line 2234
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onContactChanged: initial = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2235
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processContactChanged(Z)V

    .line 2236
    return-void
.end method

.method private onImsSettingsUpdate(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 3394
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(I)V

    .line 3396
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    if-ne v0, v1, :cond_2

    .line 3397
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v1, "omadm/./3GPP_IMS/EAB_SETTING"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3398
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->getBadEventProgress(I)Z

    move-result v0

    if-nez v0, :cond_2

    .line 3399
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->changeParalysed(ZI)V

    goto :goto_0

    .line 3402
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->reset(I)V

    .line 3403
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->clearCapabilitiesCache(I)V

    .line 3404
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->changeParalysed(ZI)V

    .line 3405
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 3406
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v0, :cond_1

    .line 3407
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->updateOmaDmNodes(I)V

    .line 3409
    :cond_1
    return-void

    .line 3413
    .end local v0    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_1

    .line 3418
    :cond_3
    const-string v0, "onImsSettingsUpdate: refresh configuration"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3420
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->readConfig(I)V

    .line 3422
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 3423
    .restart local v0    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v0, :cond_4

    .line 3424
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->updateOmaDmNodes(I)V

    .line 3427
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->isPollingPeriodUpdated()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v1, p1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->isReadyToRequest(I)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3428
    const/4 v1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 3430
    :cond_5
    return-void

    .line 3414
    .end local v0    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :cond_6
    :goto_1
    const-string v0, "onImsSettingsUpdate: not ready"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3415
    return-void
.end method

.method private onOwnCapabilitiesChanged(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 1170
    const-string v0, "CapabilityDiscModule"

    const-string v1, "onOwnCapabilitiesChanged:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1171
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 1172
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    invoke-interface {v1, p1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->setOwnCapabilities(ILcom/sec/ims/options/Capabilities;)V

    .line 1174
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onOwnCapabilitiesChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1175
    return-void
.end method

.method private onRetrySyncContact()V
    .locals 5

    .line 3914
    const-string v0, "CapabilityDiscModule"

    const-string v1, "onRetrySyncContact"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3915
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "N,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x12010009

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 3916
    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(I)V

    .line 3918
    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    .line 3919
    const-string v1, "onRetrySyncContact: max retry count exceed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3920
    return-void

    .line 3923
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/ContactCache;->getContactProviderStatus()I

    move-result v2

    .line 3924
    .local v2, "contactProviderStatus":I
    if-ltz v2, :cond_1

    .line 3925
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    .line 3926
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->syncContact()V

    goto :goto_0

    .line 3928
    :cond_1
    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    .line 3929
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRetrySyncContact: contactProvider is not yet ready, retrycount = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRetrySyncContactCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3931
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v3, 0x7530

    invoke-virtual {p0, v0, v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 3934
    :goto_0
    return-void
.end method

.method private onUpdateCapabilities(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;ILjava/util/List;IZLjava/lang/String;)V
    .locals 18
    .param p2, "availFeatures"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p5, "pidf"    # Ljava/lang/String;
    .param p6, "lastSeen"    # I
    .param p8, "phoneId"    # I
    .param p9, "isTokenUsed"    # Z
    .param p10, "extFetaure"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J",
            "Lcom/sec/internal/ims/options/CapExResult;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;IZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 2912
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local p7, "paidList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p4

    move/from16 v14, p8

    const-string v0, "CapabilityDiscModule"

    if-nez v12, :cond_0

    .line 2913
    const-string/jumbo v1, "onUpdateCapabilities: uris null, return"

    invoke-static {v0, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2914
    return-void

    .line 2917
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v1

    .line 2918
    .local v15, "numberList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 2919
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v2, :cond_1

    .line 2920
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v15, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2922
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    goto :goto_0

    .line 2923
    :cond_2
    const/4 v1, 0x0

    invoke-interface {v12, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    move-wide/from16 v2, p2

    invoke-direct {v11, v14, v2, v3, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterInCallFeatures(IJLcom/sec/ims/util/ImsUri;)J

    move-result-wide v16

    .line 2925
    .end local p2    # "availFeatures":J
    .local v16, "availFeatures":J
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateCapabilities: uriList "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2926
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateCapabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " result "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " features "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2927
    invoke-static/range {v16 .. v17}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2926
    invoke-static {v0, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2929
    iput-object v13, v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastCapExResult:Lcom/sec/internal/ims/options/CapExResult;

    .line 2930
    invoke-direct {v11, v14}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2931
    return-void

    .line 2934
    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, v16

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processUpdateCapabilities(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;ILjava/util/List;IZLjava/lang/String;)V

    .line 2936
    return-void
.end method

.method private onUserSwitched()V
    .locals 5

    .line 3467
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v0

    .line 3468
    .local v0, "userId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUserSwitched: userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CapabilityDiscModule"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3469
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 3470
    .local v2, "phoneId":Ljava/lang/Integer;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 3471
    .local v3, "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    monitor-enter v3

    .line 3472
    :try_start_0
    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 3473
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3474
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3475
    .end local v2    # "phoneId":Ljava/lang/Integer;
    .end local v3    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    goto :goto_0

    .line 3473
    .restart local v2    # "phoneId":Ljava/lang/Integer;
    .restart local v3    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    .line 3476
    .end local v2    # "phoneId":Ljava/lang/Integer;
    .end local v3    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->isDisableInitialScan()Z

    move-result v1

    if-nez v1, :cond_1

    .line 3477
    const-string v1, "CapabilityDiscModule"

    const-string/jumbo v2, "onUserSwitched: start ContactCache"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3478
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/ContactCache;->stop()V

    .line 3479
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/ContactCache;->start()V

    .line 3480
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/ContactCache;->sendMessageContactSync()V

    .line 3482
    :cond_1
    return-void
.end method

.method private poll(ZI)V
    .locals 17
    .param p1, "isPeriodic"    # Z
    .param p2, "phoneId"    # I

    .line 2666
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "poll: isPeriodic = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    .line 2667
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " contacts"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2666
    const-string v4, "CapabilityDiscModule"

    invoke-static {v4, v3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2668
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CapabilityDiscModule<"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ">: poll: isPeriodic = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    .line 2669
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " contacts"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2668
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 2670
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    .line 2671
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2670
    const v4, 0x12010001

    invoke-static {v4, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2673
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(I)V

    .line 2674
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->stopThrottledRetryTimer()V

    .line 2676
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    .line 2677
    .local v4, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_1d

    if-eqz v4, :cond_0

    .line 2678
    const-string/jumbo v5, "poll_allowed"

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1d

    :cond_0
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 2679
    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1

    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v5, v3}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->isReadyToRequest(I)Z

    move-result v5

    if-nez v5, :cond_1

    goto/16 :goto_d

    .line 2685
    :cond_1
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1c

    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_c

    .line 2691
    :cond_2
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v7, 0x3e8

    if-lt v5, v7, :cond_3

    .line 2692
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/options/ContactCache;->setThrottleContactSync(Z)V

    goto :goto_0

    .line 2693
    :cond_3
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/16 v7, 0x64

    if-gt v5, v7, :cond_4

    .line 2694
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/options/ContactCache;->setThrottleContactSync(Z)V

    .line 2702
    :cond_4
    :goto_0
    if-eqz v2, :cond_5

    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 2703
    invoke-direct {v1, v3, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->fillPollingList(IZ)V

    goto :goto_1

    .line 2704
    :cond_5
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 2705
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v5, "poll: no uris to request"

    invoke-static {v0, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2706
    return-void

    .line 2709
    :cond_6
    :goto_1
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    .line 2710
    .local v5, "current":Ljava/util/Date;
    iget-object v7, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v7, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingRatePeriod()J

    move-result-wide v7

    .line 2711
    .local v7, "pollingRatePeriod":J
    invoke-direct {v1, v5, v7, v8, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->trimPollingHistory(Ljava/util/Date;JI)V

    .line 2712
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "poll: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " request sent in "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " seconds."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "CapabilityDiscModule"

    invoke-static {v10, v3, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2717
    const/4 v9, 0x0

    .line 2718
    .local v9, "retry":Z
    iget-object v10, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v10}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingRate()I

    move-result v10

    iget-object v11, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    sub-int/2addr v10, v11

    .line 2719
    .local v10, "room":I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "poll: room: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "CapabilityDiscModule"

    invoke-static {v12, v3, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2721
    iget-object v11, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v11, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v11

    iget-object v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    if-ne v11, v12, :cond_f

    .line 2722
    const-string v11, "CapabilityDiscModule"

    const-string/jumbo v12, "poll: PresenceModule"

    invoke-static {v11, v3, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2723
    const/4 v11, 0x0

    .line 2724
    .local v11, "subscribed":I
    if-gtz v10, :cond_7

    if-nez v2, :cond_d

    .line 2729
    :cond_7
    iget-object v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 2730
    .local v12, "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    monitor-enter v12

    .line 2731
    :try_start_0
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-ne v13, v0, :cond_9

    .line 2732
    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/sec/ims/util/ImsUri;

    .line 2733
    if-eqz v2, :cond_8

    sget-object v14, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    goto :goto_2

    .line 2734
    :cond_8
    sget-object v14, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_CONTACT_CHANGE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    :goto_2
    nop

    .line 2732
    invoke-direct {v1, v13, v14, v6, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)Z

    move-result v13

    if-eqz v13, :cond_b

    .line 2735
    const/4 v11, 0x1

    .line 2736
    invoke-interface {v12}, Ljava/util/List;->clear()V

    goto :goto_4

    .line 2739
    :cond_9
    nop

    .line 2740
    if-eqz v2, :cond_a

    sget-object v13, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    goto :goto_3

    .line 2741
    :cond_a
    sget-object v13, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_CONTACT_CHANGE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    .line 2739
    :goto_3
    invoke-direct {v1, v12, v13, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestCapabilityExchange(Ljava/util/List;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)I

    move-result v13

    move v11, v13

    .line 2743
    :cond_b
    :goto_4
    monitor-exit v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2744
    iget-object v13, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v13, v14, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2746
    if-le v11, v0, :cond_c

    .line 2747
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v13

    iput-wide v13, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastListSubscribeStamp:J

    .line 2749
    :cond_c
    if-eqz v2, :cond_d

    if-lez v11, :cond_d

    .line 2750
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2754
    .end local v12    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_d
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_e

    .line 2755
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "poll: remained mUrisToRequest size: "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    .line 2756
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2755
    const-string v12, "CapabilityDiscModule"

    invoke-static {v12, v3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2757
    const/4 v9, 0x1

    .line 2759
    .end local v11    # "subscribed":I
    :cond_e
    goto/16 :goto_8

    .line 2743
    .restart local v11    # "subscribed":I
    .restart local v12    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 2761
    .end local v11    # "subscribed":I
    .end local v12    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_f
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v11, "poll: OptionsModule"

    invoke-static {v0, v3, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2762
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/util/List;

    .line 2763
    .local v11, "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    monitor-enter v11

    .line 2764
    :try_start_2
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2765
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/ims/util/ImsUri;>;"
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_13

    .line 2766
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/ims/util/ImsUri;

    .line 2768
    .local v12, "uri":Lcom/sec/ims/util/ImsUri;
    if-nez v10, :cond_10

    .line 2769
    const-string v13, "CapabilityDiscModule"

    const-string/jumbo v14, "poll: room is 0"

    invoke-static {v13, v3, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2770
    goto :goto_7

    .line 2773
    :cond_10
    sget-object v13, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-direct {v1, v12, v13, v6, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)Z

    move-result v13

    if-eqz v13, :cond_11

    .line 2774
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 2775
    iget-object v13, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2776
    add-int/lit8 v10, v10, -0x1

    goto :goto_6

    .line 2778
    :cond_11
    const/4 v9, 0x1

    .line 2781
    :goto_6
    iget-object v13, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    iget-object v14, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v14, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v14}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingRate()I

    move-result v14

    if-lt v13, v14, :cond_12

    .line 2782
    goto :goto_7

    .line 2784
    .end local v12    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_12
    goto :goto_5

    .line 2785
    :cond_13
    :goto_7
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v12

    if-lez v12, :cond_14

    .line 2786
    const-string v12, "CapabilityDiscModule"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "poll: remained mUrisToRequest size: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v3, v13}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2787
    const/4 v9, 0x1

    .line 2789
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/ims/util/ImsUri;>;"
    :cond_14
    monitor-exit v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2790
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v0, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2793
    .end local v11    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :goto_8
    const-wide/16 v11, 0x0

    .line 2798
    .local v11, "delay":J
    const-wide/16 v15, 0x3e8

    if-eqz v9, :cond_18

    .line 2799
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    if-ne v0, v6, :cond_16

    .line 2800
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollListSubExpiry()I

    move-result v0

    if-nez v0, :cond_15

    .line 2801
    const-wide/16 v11, 0x7530

    goto :goto_9

    .line 2803
    :cond_15
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 2804
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollListSubExpiry()I

    move-result v6

    int-to-long v13, v6

    invoke-interface {v0, v13, v14}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getThrottledDelay(J)J

    move-result-wide v13

    mul-long v11, v13, v15

    .line 2806
    :goto_9
    if-nez v10, :cond_17

    const-wide/16 v13, 0x0

    cmp-long v0, v7, v13

    if-eqz v0, :cond_17

    .line 2807
    mul-long/2addr v15, v7

    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v13, v0

    mul-long/2addr v13, v11

    sub-long v11, v15, v13

    goto :goto_a

    .line 2811
    :cond_16
    mul-long v11, v7, v15

    .line 2814
    :cond_17
    :goto_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "poll: throttled delay: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "CapabilityDiscModule"

    invoke-static {v6, v3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2818
    invoke-direct {v1, v2, v11, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->startThrottledRetryTimer(ZJ)V

    .line 2819
    return-void

    .line 2821
    :cond_18
    iput-boolean v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    .line 2823
    if-eqz v2, :cond_1b

    .line 2824
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingPeriod()I

    move-result v0

    int-to-long v13, v0

    mul-long/2addr v13, v15

    .line 2825
    .end local v11    # "delay":J
    .local v13, "delay":J
    const-string/jumbo v0, "use_rand_delay_periodic_poll"

    invoke-interface {v4, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 2826
    invoke-static {v3, v13, v14}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->getRandomizedDelayForPeriodicPolling(IJ)J

    move-result-wide v11

    .end local v13    # "delay":J
    .restart local v11    # "delay":J
    goto :goto_b

    .line 2825
    .end local v11    # "delay":J
    .restart local v13    # "delay":J
    :cond_19
    move-wide v11, v13

    .line 2829
    .end local v13    # "delay":J
    .restart local v11    # "delay":J
    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "poll: randomized delay: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v13, "CapabilityDiscModule"

    invoke-static {v13, v3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2830
    const-wide/16 v13, 0x0

    cmp-long v0, v11, v13

    if-lez v0, :cond_1a

    .line 2831
    invoke-direct {v1, v11, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->startPollingTimer(J)V

    .line 2832
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v13

    invoke-direct {v1, v13, v14}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->savePollTimestamp(J)V

    .line 2835
    :cond_1a
    const/16 v0, 0x10

    const/4 v13, 0x0

    invoke-virtual {v1, v0, v3, v6, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v13, 0x2710

    invoke-virtual {v1, v0, v13, v14}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2837
    :cond_1b
    return-void

    .line 2789
    .local v11, "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    .line 2686
    .end local v5    # "current":Ljava/util/Date;
    .end local v7    # "pollingRatePeriod":J
    .end local v9    # "retry":Z
    .end local v10    # "room":I
    .end local v11    # "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_1c
    :goto_c
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v5, "poll: not registered."

    invoke-static {v0, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2687
    iput-boolean v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    .line 2688
    return-void

    .line 2680
    :cond_1d
    :goto_d
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v5, "poll: cancel poll request"

    invoke-static {v0, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2681
    iput-boolean v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePollingGuard:Z

    .line 2682
    return-void
.end method

.method private prepareResponse(Ljava/util/List;JLjava/lang/String;ILjava/lang/String;)V
    .locals 20
    .param p2, "availFeatures"    # J
    .param p4, "txId"    # Ljava/lang/String;
    .param p5, "phoneId"    # I
    .param p6, "extDestFeature"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 2098
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move/from16 v12, p5

    const-string v4, "CapabilityDiscModule"

    const-string/jumbo v5, "prepareResponse"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2099
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v5, :cond_9

    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    move-object/from16 v15, p6

    goto/16 :goto_3

    .line 2103
    :cond_0
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    iget v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    const/4 v8, 0x0

    invoke-interface {v5, v6, v7, v8, v12}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v13

    .line 2105
    .local v13, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v5, v5

    .line 2107
    .local v5, "features":J
    const-string v7, ""

    .line 2108
    .local v7, "extFeature":Ljava/lang/String;
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v9}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v14

    .line 2109
    .local v14, "extOwnFeatures":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static/range {p6 .. p6}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static {v14}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v9

    if-nez v9, :cond_1

    .line 2110
    new-instance v9, Ljava/util/ArrayList;

    const-string v10, ","

    move-object/from16 v15, p6

    invoke-virtual {v15, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2111
    .local v9, "extDestFeaturesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v9, v14}, Ljava/util/List;->retainAll(Ljava/util/Collection;)Z

    .line 2112
    invoke-static {v9}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v11

    if-nez v11, :cond_2

    .line 2113
    invoke-static {v10, v9}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v7

    move-object v11, v7

    goto :goto_0

    .line 2109
    .end local v9    # "extDestFeaturesList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    move-object/from16 v15, p6

    .line 2116
    :cond_2
    move-object v11, v7

    .end local v7    # "extFeature":Ljava/lang/String;
    .local v11, "extFeature":Ljava/lang/String;
    :goto_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Common extfeature: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2118
    const/4 v7, -0x1

    .line 2120
    .local v7, "lastSeen":I
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/sec/internal/ims/util/BlockedNumberUtil;->isBlockedNumber(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 2121
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v9}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v9

    invoke-direct {v0, v9, v10, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v5

    .line 2122
    sget v9, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v9, v9

    cmp-long v9, v2, v9

    if-eqz v9, :cond_3

    .line 2123
    and-long/2addr v5, v2

    .line 2125
    :cond_3
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v9, v12}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_4

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v9, v12}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v9}, Lcom/sec/internal/ims/options/CapabilityConfig;->isLastSeenActive()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 2126
    const-string v9, "lastseen"

    invoke-direct {v0, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isServiceRegistered(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    sget-wide v9, Lcom/sec/ims/options/Capabilities;->FEATURE_LAST_SEEN_ACTIVE:J

    .line 2127
    invoke-static {v2, v3, v9, v10}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 2128
    const-string/jumbo v9, "setting last seen active"

    invoke-static {v4, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2129
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getLastSeen()I

    move-result v7

    .line 2131
    :cond_4
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/util/ImsUri;

    invoke-direct {v0, v12, v5, v6, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterInCallFeatures(IJLcom/sec/ims/util/ImsUri;)J

    move-result-wide v4

    move-wide/from16 v17, v4

    move/from16 v19, v7

    .end local v5    # "features":J
    .local v4, "features":J
    goto/16 :goto_1

    .line 2133
    .end local v4    # "features":J
    .restart local v5    # "features":J
    :cond_5
    invoke-static/range {p5 .. p5}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v9

    const-string v10, "block_msg"

    invoke-interface {v9, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 2134
    new-instance v9, Ljava/util/HashSet;

    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getChatServiceList()[Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 2135
    .local v9, "chatService":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v13, v9}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 2136
    iget-object v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v10, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/ims/options/Capabilities;

    move v10, v7

    .end local v7    # "lastSeen":I
    .local v10, "lastSeen":I
    invoke-virtual {v8}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v7

    invoke-direct {v0, v7, v8, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v5

    .line 2137
    sget v7, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v7, v7

    cmp-long v7, v2, v7

    if-eqz v7, :cond_6

    .line 2138
    and-long/2addr v5, v2

    .line 2140
    :cond_6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Number is blocked respond with Chat tag : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2141
    .end local v9    # "chatService":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-wide/from16 v17, v5

    move/from16 v19, v10

    goto :goto_1

    .line 2142
    .end local v10    # "lastSeen":I
    .restart local v7    # "lastSeen":I
    :cond_7
    move v10, v7

    .end local v7    # "lastSeen":I
    .restart local v10    # "lastSeen":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Number is blocked respond with empty tags : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x0

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    move-wide/from16 v17, v5

    move/from16 v19, v10

    .line 2146
    .end local v5    # "features":J
    .end local v10    # "lastSeen":I
    .local v17, "features":J
    .local v19, "lastSeen":I
    :goto_1
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    .line 2147
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    const/4 v5, 0x0

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    move-wide/from16 v6, v17

    move-object/from16 v8, p4

    move/from16 v9, v19

    move/from16 v10, p5

    move-object/from16 v16, v11

    .end local v11    # "extFeature":Ljava/lang/String;
    .local v16, "extFeature":Ljava/lang/String;
    invoke-virtual/range {v4 .. v11}, Lcom/sec/internal/ims/options/OptionsModule;->sendCapexResponse(Lcom/sec/ims/util/ImsUri;JLjava/lang/String;IILjava/lang/String;)Z

    goto :goto_2

    .line 2146
    .end local v16    # "extFeature":Ljava/lang/String;
    .restart local v11    # "extFeature":Ljava/lang/String;
    :cond_8
    move-object/from16 v16, v11

    .line 2149
    .end local v11    # "extFeature":Ljava/lang/String;
    .restart local v16    # "extFeature":Ljava/lang/String;
    :goto_2
    return-void

    .line 2099
    .end local v13    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v14    # "extOwnFeatures":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v16    # "extFeature":Ljava/lang/String;
    .end local v17    # "features":J
    .end local v19    # "lastSeen":I
    :cond_9
    move-object/from16 v15, p6

    .line 2100
    :goto_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "prepareResponse: mRegMan or mImsRegInfo is null for phoneid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2101
    return-void
.end method

.method private processCallStateChanged(ILjava/util/concurrent/CopyOnWriteArrayList;)V
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 1021
    .local p2, "calls":Ljava/util/concurrent/CopyOnWriteArrayList;, "Ljava/util/concurrent/CopyOnWriteArrayList<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;

    invoke-direct {v0, p0, p2, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/concurrent/CopyOnWriteArrayList;I)V

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->post(Ljava/lang/Runnable;)Z

    .line 1158
    return-void
.end method

.method private processConfigured(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 467
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mModuleHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$3;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 508
    return-void
.end method

.method private processContactChanged(Z)V
    .locals 2
    .param p1, "initial"    # Z

    .line 2239
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2377
    return-void
.end method

.method private processDeregistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 969
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mModuleHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$5;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/ImsRegistration;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 997
    return-void
.end method

.method private processStop()V
    .locals 2

    .line 897
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mModuleHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$4;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 927
    return-void
.end method

.method private processUpdateCapabilities(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;ILjava/util/List;IZLjava/lang/String;)V
    .locals 15
    .param p2, "availFeatures"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p5, "pidf"    # Ljava/lang/String;
    .param p6, "lastSeen"    # I
    .param p8, "phoneId"    # I
    .param p9, "isTokenUsed"    # Z
    .param p10, "extFeature"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J",
            "Lcom/sec/internal/ims/options/CapExResult;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;IZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 2943
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local p7, "paidList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object v12, p0

    iget-object v13, v12, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v14, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;

    move-object v0, v14

    move-object v1, p0

    move/from16 v2, p8

    move-object/from16 v3, p1

    move-wide/from16 v4, p2

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;ILjava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;ILjava/util/List;ZLjava/lang/String;)V

    invoke-virtual {v13, v14}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3020
    return-void
.end method

.method private registerSimCardEventListener()V
    .locals 4

    .line 3960
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    if-nez v0, :cond_2

    .line 3961
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    .line 3962
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3963
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 3964
    .local v0, "mSimManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 3965
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->registerSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 3966
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 3967
    .end local v0    # "mSimManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    :cond_0
    goto :goto_1

    .line 3968
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 3969
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mSimEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$SimEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerSimCardEventListener(Lcom/sec/internal/ims/imsservice/ISimEventListener;)V

    .line 3972
    .end local v0    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_2
    :goto_1
    return-void
.end method

.method private requestCapabilityExchange(Ljava/util/List;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)I
    .locals 7
    .param p2, "requestType"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;",
            "I)I"
        }
    .end annotation

    .line 2380
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 2383
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestCapabilityExchange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " contacts"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "CapabilityDiscModule"

    invoke-static {v3, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2385
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2386
    .local v1, "notAllowedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    .line 2387
    .local v5, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-direct {p0, v5, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isAllowedPrefixesUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v6

    if-nez v6, :cond_1

    .line 2388
    invoke-static {v5}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotRoleSession(Lcom/sec/ims/util/ImsUri;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 2389
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2391
    .end local v5    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    goto :goto_0

    .line 2392
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_3

    .line 2393
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "requestCapabilityExchange: remove notAllowedUris = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, p3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2394
    invoke-interface {p1, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 2395
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " contacts after removed notAllowedUris"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2396
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_3

    .line 2397
    return v0

    .line 2401
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v0, p1, p2, p3}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->requestCapabilityExchange(Ljava/util/List;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)I

    move-result v0

    return v0

    .line 2381
    .end local v1    # "notAllowedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_4
    :goto_1
    return v0
.end method

.method private requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)Z
    .locals 19
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p3, "isAlwaysForce"    # Z
    .param p4, "phoneId"    # I

    .line 2405
    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move/from16 v11, p4

    const-string v1, ""

    .line 2406
    .local v1, "extFeature":Ljava/lang/String;
    iget-object v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 2407
    iget-object v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v2

    const-string v3, ","

    invoke-static {v3, v2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    move-object v12, v1

    goto :goto_0

    .line 2406
    :cond_0
    move-object v12, v1

    .line 2409
    .end local v1    # "extFeature":Ljava/lang/String;
    .local v12, "extFeature":Ljava/lang/String;
    :goto_0
    const/4 v1, 0x0

    const-string v2, "CapabilityDiscModule"

    if-eqz v10, :cond_a

    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v11}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    move-object/from16 v15, p2

    goto/16 :goto_2

    .line 2414
    :cond_1
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v13

    .line 2415
    .local v13, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-nez v13, :cond_2

    .line 2416
    const-string/jumbo v3, "requestCapabilityExchange: mnoStrategy is null."

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2417
    return v1

    .line 2420
    :cond_2
    invoke-direct {v0, v10, v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isAllowedPrefixesUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_3

    .line 2421
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotRoleSession(Lcom/sec/ims/util/ImsUri;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 2422
    const-string/jumbo v1, "requestCapabilityExchange: isAllowedPrefixesUri and hasChatbotRoleSession are false."

    invoke-static {v2, v11, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2423
    return v4

    .line 2426
    :cond_3
    invoke-interface {v13, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isCapabilityValidUri(Lcom/sec/ims/util/ImsUri;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 2427
    const-string/jumbo v1, "requestCapabilityExchange: isPresenceValidUri is false."

    invoke-static {v2, v11, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2428
    return v4

    .line 2431
    :cond_4
    invoke-direct {v0, v10, v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2432
    return v4

    .line 2435
    :cond_5
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasUriBotPlatform(Lcom/sec/ims/util/ImsUri;)Z

    move-result v3

    if-eqz v3, :cond_6

    const-string/jumbo v3, "user"

    invoke-virtual {v10, v3}, Lcom/sec/ims/util/ImsUri;->getParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 2436
    const-string/jumbo v3, "remove user=phone param for chatbot serviceId"

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2437
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/util/ImsUri;->removeUserParam()V

    .line 2441
    :cond_6
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v3, :cond_9

    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/ImsRegistration;

    move-object v14, v3

    .local v14, "regi":Lcom/sec/ims/ImsRegistration;
    if-nez v3, :cond_7

    move-object/from16 v15, p2

    goto/16 :goto_1

    .line 2445
    :cond_7
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isSuspended(I)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 2446
    const-string v3, "both phoneId 0 and phoneId 1 was suspended, cannot exchange capabilities."

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2447
    return v1

    .line 2450
    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestCapabilityExchange: uri = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2451
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "requestCapabilityExchange: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", requesttype: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, p2

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", isAlwaysForce: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2454
    iget-object v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-virtual {v14}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    iget v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    invoke-interface {v2, v3, v4, v1, v11}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v8

    .line 2456
    .local v8, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v1

    .line 2457
    .local v1, "features":J
    invoke-direct {v0, v11, v1, v2, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterInCallFeatures(IJLcom/sec/ims/util/ImsUri;)J

    move-result-wide v16

    .line 2459
    .end local v1    # "features":J
    .local v16, "features":J
    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v11}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    const/4 v3, 0x0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move-wide/from16 v6, v16

    move-object/from16 v18, v8

    .end local v8    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v18, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move/from16 v8, p4

    move-object v9, v12

    invoke-interface/range {v1 .. v9}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZJILjava/lang/String;)Z

    move-result v1

    return v1

    .line 2441
    .end local v14    # "regi":Lcom/sec/ims/ImsRegistration;
    .end local v16    # "features":J
    .end local v18    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_9
    move-object/from16 v15, p2

    .line 2442
    :goto_1
    const-string/jumbo v3, "requestCapabilityExchange: mRegMan or ImsRegistration is null"

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2443
    return v1

    .line 2409
    .end local v13    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :cond_a
    move-object/from16 v15, p2

    .line 2410
    :goto_2
    const-string/jumbo v3, "requestCapabilityExchange: uri or mControl is null"

    invoke-static {v2, v11, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2411
    return v1
.end method

.method private requestInitialCapabilitiesQuery(I)V
    .locals 12
    .param p1, "phoneId"    # I

    .line 2592
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "requestInitialCapabilitiesQuery:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2594
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(ILjava/lang/Object;)V

    .line 2596
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string/jumbo v3, "poll_allowed"

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->isDisableInitialScan()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2597
    const-string/jumbo v1, "requestInitialCapabilitiesQuery: disable initial scan"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2598
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mInitialQuery:Z

    if-eqz v0, :cond_0

    .line 2599
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mInitialQuery:Z

    .line 2600
    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v4, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x2710

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2602
    :cond_0
    return-void

    .line 2605
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/ContactCache;->isReady()Z

    move-result v1

    const-wide/16 v5, 0x3e8

    if-nez v1, :cond_2

    .line 2606
    const-string/jumbo v1, "requestInitialCapabilitiesQuery: contact is not ready. retry in 1 second."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2608
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, v5, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2609
    return-void

    .line 2612
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v1, p1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->isReadyToRequest(I)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    goto/16 :goto_1

    .line 2616
    :cond_3
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 2617
    .local v1, "current":Ljava/util/Date;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "requestInitialCapabilitiesQuery: current "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " mLastPollTimestamp "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " mPollingPeriod "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 2619
    invoke-virtual {v7, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingPeriod()I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2617
    invoke-static {v0, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2620
    invoke-direct {p0, v1, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isPollingInProgress(Ljava/util/Date;I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2621
    const-string/jumbo v2, "requestInitialCapabilitiesQuery: Polling already in progress"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2622
    return-void

    .line 2624
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingPeriod()I

    move-result v2

    const/4 v7, 0x1

    if-lez v2, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingRate()I

    move-result v2

    if-lez v2, :cond_7

    .line 2625
    iget-wide v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    const-wide/16 v8, 0x0

    cmp-long v10, v2, v8

    if-nez v10, :cond_5

    .line 2626
    const-string/jumbo v2, "requestInitialCapabilitiesQuery: Polling has not been performed yet, start polling"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2629
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v7, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_2

    .line 2631
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingPeriod()I

    move-result v0

    int-to-long v10, v0

    mul-long/2addr v10, v5

    add-long/2addr v2, v10

    .line 2632
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    sub-long/2addr v2, v5

    .line 2633
    .local v2, "delay":J
    cmp-long v0, v2, v8

    if-lez v0, :cond_6

    .line 2634
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v7, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 2635
    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->startPollingTimer(J)V

    goto :goto_0

    .line 2637
    :cond_6
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v7, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 2639
    .end local v2    # "delay":J
    :goto_0
    goto :goto_2

    .line 2642
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2643
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2644
    invoke-direct {p0, v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onContactChanged(Z)V

    goto :goto_2

    .line 2646
    :cond_8
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mInitialQuery:Z

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onContactChanged(Z)V

    .line 2647
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mInitialQuery:Z

    if-eqz v0, :cond_a

    .line 2648
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mInitialQuery:Z

    goto :goto_2

    .line 2613
    .end local v1    # "current":Ljava/util/Date;
    :cond_9
    :goto_1
    const-string/jumbo v1, "requestInitialCapabilitiesQuery: not ready. retry in 1 second."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2614
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, v5, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2653
    :cond_a
    :goto_2
    return-void
.end method

.method private savePollTimestamp(J)V
    .locals 3
    .param p1, "timestamp"    # J

    .line 3375
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v1, "capdiscovery"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3377
    .local v0, "sp":Landroid/content/SharedPreferences;
    iput-wide p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    .line 3379
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 3380
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string/jumbo v2, "pollTimestamp"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 3381
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3382
    return-void
.end method

.method private saveUserLastActiveTimeStamp(J)V
    .locals 3
    .param p1, "timestamp"    # J

    .line 3385
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v1, "capdiscovery"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3386
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v1, "CapabilityDiscModule"

    const-string/jumbo v2, "save last seen active"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3387
    iput-wide p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    .line 3388
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 3389
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "lastseenactive"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 3390
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3391
    return-void
.end method

.method private sendRCSCInfoToHQM(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3670
    if-gez p1, :cond_0

    .line 3671
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendRCSCInfoToHQM : phoneId is invaild "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3672
    const/4 p1, 0x0

    .line 3674
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->sendRCSCInfoToHQM()V

    .line 3675
    return-void
.end method

.method private sendRCSLInfoToHQM(ZI)Z
    .locals 3
    .param p1, "isLatcing"    # Z
    .param p2, "phoneId"    # I

    .line 3652
    if-gez p2, :cond_0

    .line 3653
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendRCSLInfoToHQM : phoneId is invaild "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3654
    const/4 p2, 0x0

    .line 3657
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 3658
    .local v0, "rcsmKeys":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    xor-int/lit8 v1, p1, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "LTCH"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3660
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v2, "RCSL"

    invoke-static {v1, v2, p2, v0}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->sendRCSInfoToHQM(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;)Z

    move-result v1

    return v1
.end method

.method private setHasVideoOwn(J)V
    .locals 2
    .param p1, "features"    # J

    .line 2197
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_VIDEO:I

    int-to-long v0, v0

    invoke-static {p1, p2, v0, v1}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v0

    const-string v1, "CapabilityDiscModule"

    if-eqz v0, :cond_0

    .line 2198
    const-string/jumbo v0, "setVideoOwn: has video"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2199
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mHasVideoOwn:Z

    goto :goto_0

    .line 2201
    :cond_0
    const-string/jumbo v0, "setVideoOwn: no video"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2202
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mHasVideoOwn:Z

    .line 2204
    :goto_0
    return-void
.end method

.method private startPollingTimer(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 3288
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingPeriod()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    .line 3289
    .local v0, "delay":J
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    const-string/jumbo v3, "use_rand_delay_periodic_poll"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3290
    invoke-static {p1, v0, v1}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->getRandomizedDelayForPeriodicPolling(IJ)J

    move-result-wide v0

    .line 3293
    :cond_0
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_1

    .line 3294
    return-void

    .line 3296
    :cond_1
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->startPollingTimer(J)V

    .line 3297
    return-void
.end method

.method private startPollingTimer(J)V
    .locals 4
    .param p1, "millis"    # J

    .line 3300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startPollingTimer: millis "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3302
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 3303
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->stopPollingTimer()V

    .line 3306
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.internal.ims.options.poll_timeout"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3308
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingIntent:Landroid/app/PendingIntent;

    .line 3311
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingIntent:Landroid/app/PendingIntent;

    invoke-static {v1, v2, p1, p2}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 3312
    return-void
.end method

.method private startThrottledRetryTimer(ZJ)V
    .locals 4
    .param p1, "isPeriodic"    # Z
    .param p2, "millis"    # J

    .line 3324
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->stopThrottledRetryTimer()V

    .line 3325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startThrottledRetryTimer: isPeriodic = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", millis "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3327
    const-wide/32 v0, 0xea60

    cmp-long v0, p2, v0

    if-gez v0, :cond_0

    .line 3328
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    .line 3329
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 3330
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 3329
    invoke-virtual {v0, v1, v2, p2, p3}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    goto :goto_0

    .line 3332
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.internal.ims.options.sub_throttled_timeout"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3333
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "IS_PERIODIC"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3335
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mThrottledIntent:Landroid/app/PendingIntent;

    .line 3338
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mThrottledIntent:Landroid/app/PendingIntent;

    invoke-static {v1, v2, p2, p3}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 3340
    .end local v0    # "intent":Landroid/content/Intent;
    :goto_0
    return-void
.end method

.method private stopPollingTimer()V
    .locals 2

    .line 3315
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "stopPollingTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3317
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 3318
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 3319
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingIntent:Landroid/app/PendingIntent;

    .line 3321
    :cond_0
    return-void
.end method

.method private stopThrottledRetryTimer()V
    .locals 2

    .line 3343
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "stopThrottledRetryTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3345
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 3347
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mThrottledIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_0

    .line 3348
    return-void

    .line 3351
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 3352
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mThrottledIntent:Landroid/app/PendingIntent;

    .line 3353
    return-void
.end method

.method private syncContact()V
    .locals 2

    .line 3433
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "syncContact:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3434
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 3435
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3436
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->_syncContact(Lcom/sec/internal/ims/util/Mno;)V

    .line 3438
    :cond_1
    return-void
.end method

.method private trimPollingHistory(Ljava/util/Date;JI)V
    .locals 6
    .param p1, "current"    # Ljava/util/Date;
    .param p2, "pollingRatePeriod"    # J
    .param p4, "phoneId"    # I

    .line 2524
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPollingHistory:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2526
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Date;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p4}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 2527
    return-void

    .line 2529
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2530
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Date;

    .line 2532
    .local v1, "date":Ljava/util/Date;
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    mul-long/2addr v4, p2

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 2533
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 2536
    .end local v1    # "date":Ljava/util/Date;
    :cond_1
    return-void
.end method

.method private updateExpCapInfoExpiry(Lcom/sec/ims/options/Capabilities;JI)I
    .locals 16
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "features"    # J
    .param p4, "phoneId"    # I

    .line 3621
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    move/from16 v3, p4

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/options/Capabilities;->getExpCapInfoExpiry()I

    move-result v4

    .line 3622
    .local v4, "expCapInfoExpiry":I
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Lcom/sec/internal/ims/options/CapabilitiesCache;->isAvailable(J)Z

    move-result v5

    .line 3623
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Lcom/sec/internal/ims/options/CapabilitiesCache;->isAvailable(J)Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v5, v6, :cond_1

    .line 3624
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Lcom/sec/internal/ims/options/CapabilitiesCache;->isAvailable(J)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v5

    cmp-long v5, v1, v5

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    move v5, v7

    goto :goto_1

    :cond_1
    :goto_0
    move v5, v8

    .line 3626
    .local v5, "isCapChanged":Z
    :goto_1
    const-string v6, "CapabilityDiscModule"

    if-eqz v4, :cond_6

    if-eqz v5, :cond_2

    goto :goto_3

    .line 3631
    :cond_2
    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    .line 3632
    .local v9, "current":Ljava/util/Date;
    invoke-virtual {v9}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/Date;->getTime()J

    move-result-wide v12

    sub-long/2addr v10, v12

    int-to-long v12, v4

    const-wide/16 v14, 0x3e8

    mul-long/2addr v12, v14

    cmp-long v10, v10, v12

    if-ltz v10, :cond_3

    move v7, v8

    .line 3633
    .local v7, "needUpdate":Z
    :cond_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "updateExpCapInfoExpiry: expCapInfoExpiry = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ", needUpdate = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v3, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3635
    if-eqz v7, :cond_5

    .line 3636
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2
    sget-object v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exponentialCapInfoExpiry:[I

    array-length v12, v11

    sub-int/2addr v12, v8

    if-ge v10, v12, :cond_5

    .line 3637
    aget v11, v11, v10

    if-ne v4, v11, :cond_4

    .line 3638
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "updateExpCapInfoExpiry: increase to "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exponentialCapInfoExpiry:[I

    add-int/lit8 v12, v10, 0x1

    aget v11, v11, v12

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v3, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3639
    sget-object v6, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exponentialCapInfoExpiry:[I

    add-int/lit8 v8, v10, 0x1

    aget v6, v6, v8

    return v6

    .line 3636
    :cond_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 3643
    .end local v10    # "i":I
    :cond_5
    return v4

    .line 3627
    .end local v7    # "needUpdate":Z
    .end local v9    # "current":Ljava/util/Date;
    :cond_6
    :goto_3
    const-string/jumbo v8, "updateExpCapInfoExpiry: initiates expCapInfoExpiry"

    invoke-static {v6, v3, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3628
    sget-object v6, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exponentialCapInfoExpiry:[I

    aget v6, v6, v7

    return v6
.end method

.method private updateMsgAppInfo(Z)V
    .locals 14
    .param p1, "initialize"    # Z

    .line 537
    const-string v0, "CapabilityDiscModule"

    const-string v1, ""

    .line 539
    .local v1, "msgAppPkgName":Ljava/lang/String;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->getMsgAppPkgName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 540
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    .line 541
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 543
    .local v2, "info":Landroid/content/pm/ApplicationInfo;
    const-string v3, "Xbot.Version"

    .line 545
    .local v3, "msgAppMetaDataTag":Ljava/lang/String;
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    invoke-virtual {v4, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 546
    .local v4, "msgAppXbotVer":Ljava/lang/String;
    if-nez v4, :cond_0

    .line 547
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " is null"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    iget-object v5, v2, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    invoke-virtual {v5, v3}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v5

    .line 549
    .local v5, "richCardVersionFloat":F
    invoke-static {v5}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v6

    move-object v4, v6

    .line 552
    .end local v5    # "richCardVersionFloat":F
    :cond_0
    sget-wide v5, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_EXTENDED_MSG:J

    invoke-static {v5, v6}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTuple(J)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v5

    .line 553
    .local v5, "xbotMsgTuple":Lcom/sec/ims/presence/ServiceTuple;
    sget-wide v6, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_COMMUNICATION:J

    invoke-static {v6, v7}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTuple(J)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v6

    .line 554
    .local v6, "chatbotTuple":Lcom/sec/ims/presence/ServiceTuple;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "updateMsgAppInfo: msgAppPkgName:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "cur:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", new:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    iget-object v7, v5, Lcom/sec/ims/presence/ServiceTuple;->version:Ljava/lang/String;

    invoke-static {v4, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 558
    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_EXTENDED_MSG:J

    invoke-static {v7, v8, v4}, Lcom/sec/ims/presence/ServiceTuple;->setServiceVersion(JLjava/lang/String;)V

    .line 559
    if-nez p1, :cond_4

    .line 560
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 562
    .local v8, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/ims/ImsRegistration;>;"
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 563
    .local v9, "phoneId":I
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 565
    iget-object v10, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v10, v9}, Lcom/sec/internal/ims/presence/PresenceModule;->getOwnPresenceInfo(I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v10

    .line 566
    .local v10, "ownPresenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    iget-object v11, v6, Lcom/sec/ims/presence/ServiceTuple;->serviceId:Ljava/lang/String;

    invoke-virtual {v10, v11}, Lcom/sec/ims/presence/PresenceInfo;->getServiceTuple(Ljava/lang/String;)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v11

    if-nez v11, :cond_1

    .line 567
    const-string/jumbo v11, "updateMsgAppInfo: chatbot not registered"

    invoke-static {v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 570
    :cond_1
    iget-object v11, v5, Lcom/sec/ims/presence/ServiceTuple;->serviceId:Ljava/lang/String;

    invoke-virtual {v10, v11}, Lcom/sec/ims/presence/PresenceInfo;->getServiceTuple(Ljava/lang/String;)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v11

    if-eqz v11, :cond_2

    iget-object v11, v5, Lcom/sec/ims/presence/ServiceTuple;->version:Ljava/lang/String;

    const-string v12, "0.0"

    .line 571
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2

    .line 573
    const-string/jumbo v11, "updateMsgAppInfo: re PUBLISH"

    invoke-static {v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 575
    invoke-virtual {v10, v5}, Lcom/sec/ims/presence/PresenceInfo;->removeService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 576
    iput-object v4, v5, Lcom/sec/ims/presence/ServiceTuple;->version:Ljava/lang/String;

    .line 577
    invoke-virtual {v10, v5}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 579
    iget-object v11, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    iget-object v12, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0xf

    invoke-virtual {v11, v13, v12}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 580
    iget-object v11, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    iget-object v12, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {p0, v13, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 583
    :cond_2
    iget-object v11, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v11}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v11

    iput-wide v11, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOldFeature:J

    .line 584
    const-string/jumbo v11, "updateMsgAppInfo: update REGISTER"

    invoke-static {v0, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 585
    iget-object v11, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v11, v9}, Lcom/sec/internal/ims/im/ImModule;->updateExtendedBotMsgFeature(I)V

    .line 586
    iget-object v11, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v12}, Lcom/sec/ims/ImsRegistration;->getNetworkType()I

    move-result v12

    invoke-interface {v11, v9, v12}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(II)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 590
    .end local v8    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/ims/ImsRegistration;>;"
    .end local v9    # "phoneId":I
    .end local v10    # "ownPresenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    :cond_3
    :goto_1
    goto/16 :goto_0

    .line 595
    .end local v2    # "info":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "msgAppMetaDataTag":Ljava/lang/String;
    .end local v4    # "msgAppXbotVer":Ljava/lang/String;
    .end local v5    # "xbotMsgTuple":Lcom/sec/ims/presence/ServiceTuple;
    .end local v6    # "chatbotTuple":Lcom/sec/ims/presence/ServiceTuple;
    :cond_4
    goto :goto_2

    .line 593
    :catch_0
    move-exception v2

    .line 594
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "error retrieving msgapp("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ") details"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    .end local v2    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :goto_2
    return-void
.end method

.method private updatePollList(Lcom/sec/ims/util/ImsUri;ZI)Z
    .locals 5
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "needAdd"    # Z
    .param p3, "phoneId"    # I

    .line 2493
    invoke-static {p3}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 2494
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2495
    const-string v2, "CapabilityDiscModule"

    const-string/jumbo v3, "updatePollList: mnoStrategy is null."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2496
    return v1

    .line 2498
    :cond_0
    invoke-interface {v0, p1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isCapabilityValidUri(Lcom/sec/ims/util/ImsUri;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2499
    const-string v2, "CapabilityDiscModule"

    const-string/jumbo v3, "updatePollList: isCapabilityValidUri is false."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2500
    return v1

    .line 2503
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updatePollList: uri = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", needAdd = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CapabilityDiscModule"

    invoke-static {v3, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2504
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 2505
    .local v2, "urisToRequest":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    monitor-enter v2

    .line 2506
    const/4 v3, 0x1

    if-eqz p2, :cond_2

    .line 2507
    :try_start_0
    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 2508
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2509
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2510
    monitor-exit v2

    return v3

    .line 2513
    :cond_2
    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2514
    invoke-interface {v2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 2515
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2516
    monitor-exit v2

    return v3

    .line 2519
    :cond_3
    monitor-exit v2

    .line 2520
    return v1

    .line 2519
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public addFakeCapabilityInfo(Ljava/util/List;ZI)V
    .locals 6
    .param p2, "feature"    # Z
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;ZI)V"
        }
    .end annotation

    .line 1912
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    if-nez p1, :cond_0

    .line 1913
    return-void

    .line 1916
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addFakeCapabilityInfo: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1918
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1919
    .local v0, "b":Landroid/os/Bundle;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v2, "URIS"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 1921
    if-eqz p2, :cond_1

    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ALL:J

    goto :goto_0

    :cond_1
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v1, v1

    .line 1922
    .local v1, "f":J
    :goto_0
    const-string v3, "FEATURES"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 1923
    const-string v3, "PHONEID"

    invoke-virtual {v0, v3, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1924
    const/4 v3, 0x4

    sget-object v4, Lcom/sec/internal/ims/options/CapExResult;->SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    invoke-virtual {v4}, Lcom/sec/internal/ims/options/CapExResult;->ordinal()I

    move-result v4

    const/4 v5, -0x1

    invoke-virtual {p0, v3, v4, v5, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 1926
    return-void
.end method

.method public changeParalysed(ZI)V
    .locals 3
    .param p1, "mode"    # Z
    .param p2, "phoneId"    # I

    .line 1949
    const-string v0, "CapabilityDiscModule"

    const-string v1, "changeParalysed"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1950
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->getParalysed(I)Z

    move-result v1

    if-eq v1, p1, :cond_1

    .line 1951
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v1, p1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 1952
    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1953
    const-string v2, "call unpublish"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1954
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->unpublish(I)V

    .line 1962
    :cond_0
    if-nez p1, :cond_1

    invoke-direct {p0, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isCapabilityCacheEmpty(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1963
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onContactChanged(Z)V

    .line 1966
    :cond_1
    return-void
.end method

.method public clearCapabilitiesCache()V
    .locals 4

    .line 1929
    const-string v0, "CapabilityDiscModule"

    const-string v1, "clearCapabilitiesCache"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1930
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    monitor-enter v0

    .line 1931
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 1932
    .local v2, "phoneId":Ljava/lang/Integer;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/CapabilitiesCache;->clear()V

    .line 1933
    .end local v2    # "phoneId":Ljava/lang/Integer;
    goto :goto_0

    .line 1934
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1935
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->savePollTimestamp(J)V

    .line 1936
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->resetRefreshTime()V

    .line 1937
    return-void

    .line 1934
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public clearCapabilitiesCache(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 1940
    const-string v0, "CapabilityDiscModule"

    const-string v1, "clearCapabilitiesCache"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1941
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    monitor-enter v0

    .line 1942
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->clear()V

    .line 1943
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1944
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->savePollTimestamp(J)V

    .line 1945
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->resetRefreshTime()V

    .line 1946
    return-void

    .line 1943
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public deRegisterService(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 3545
    .local p1, "serviceIdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v0, "CapabilityDiscModule"

    const-string v1, "deRegisterService: called for vzw api layer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3547
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    if-ne v0, v1, :cond_0

    .line 3548
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-interface {v0, p1, v1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->deRegisterService(Ljava/util/List;I)V

    .line 3550
    :cond_0
    return-void
.end method

.method public disableFeature(JZ)V
    .locals 8
    .param p1, "feature"    # J
    .param p3, "forced"    # Z

    .line 1439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disableFeature: forced "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " feature "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1441
    invoke-static {p1, p2}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1439
    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1443
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1444
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/ims/options/Capabilities;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1445
    .local v2, "phoneId":I
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/options/Capabilities;

    .line 1446
    .local v3, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v3, p1, p2}, Lcom/sec/ims/options/Capabilities;->removeFeature(J)V

    .line 1447
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1448
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_0

    if-eqz p3, :cond_0

    .line 1449
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x5

    invoke-virtual {p0, v5, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(ILjava/lang/Object;)V

    .line 1450
    const/4 v4, 0x1

    const/4 v6, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v5, v4, v6, v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    const-wide/16 v5, 0x1f4

    invoke-virtual {p0, v4, v5, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1453
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/ims/options/Capabilities;>;"
    .end local v2    # "phoneId":I
    .end local v3    # "ownCap":Lcom/sec/ims/options/Capabilities;
    :cond_0
    goto :goto_0

    .line 1454
    :cond_1
    return-void
.end method

.method public dump()V
    .locals 5

    .line 3679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dump of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 3680
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 3681
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->dump()V

    .line 3682
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mLastPollTimestamp: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/util/Date;

    iget-wide v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 3683
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 3684
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    .line 3685
    .local v2, "config":Lcom/sec/internal/ims/options/CapabilityConfig;
    if-eqz v2, :cond_0

    .line 3686
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 3688
    .end local v2    # "config":Lcom/sec/internal/ims/options/CapabilityConfig;
    :cond_0
    goto :goto_0

    .line 3689
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache()Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->dump()V

    .line 3690
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 3691
    return-void
.end method

.method public enableFeature(JZ)V
    .locals 8
    .param p1, "feature"    # J
    .param p3, "forced"    # Z

    .line 1421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableFeature: forced "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " feature "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1423
    invoke-static {p1, p2}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1421
    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1425
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1426
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/ims/options/Capabilities;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1427
    .local v2, "phoneId":I
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/options/Capabilities;

    .line 1428
    .local v3, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v3, p1, p2}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 1429
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1430
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v4

    if-eqz v4, :cond_0

    if-eqz p3, :cond_0

    .line 1431
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x5

    invoke-virtual {p0, v5, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(ILjava/lang/Object;)V

    .line 1432
    const/4 v4, 0x1

    const/4 v6, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v5, v4, v6, v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    const-wide/16 v5, 0x1f4

    invoke-virtual {p0, v4, v5, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1435
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lcom/sec/ims/options/Capabilities;>;"
    .end local v2    # "phoneId":I
    .end local v3    # "ownCap":Lcom/sec/ims/options/Capabilities;
    :cond_0
    goto :goto_0

    .line 1436
    :cond_1
    return-void
.end method

.method public exchangeCapabilitiesForVSH(IZ)V
    .locals 13
    .param p1, "phoneId"    # I
    .param p2, "enable"    # Z

    .line 1832
    const/4 v0, 0x0

    .line 1833
    .local v0, "activeCall":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    const/4 v1, 0x0

    .line 1834
    .local v1, "nPrevConnectedCalls":I
    const-string v2, ""

    .line 1835
    .local v2, "extFeature":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v3, :cond_8

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_2

    .line 1840
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    iget v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    const/4 v6, 0x0

    invoke-interface {v3, v4, v5, v6, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v3

    .line 1842
    .local v3, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v4

    invoke-direct {p0, v4, v5, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v4

    .line 1843
    .local v4, "features":J
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v7}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 1844
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v7}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v7

    const-string v8, ","

    invoke-static {v8, v7}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    .line 1847
    :cond_1
    iget-boolean v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsNeedUpdateCallState:Z

    const/4 v8, 0x1

    if-ne v7, v8, :cond_2

    .line 1848
    iput-boolean v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsNeedUpdateCallState:Z

    .line 1851
    :cond_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1852
    .local v6, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1853
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v6, v7

    check-cast v6, Ljava/util/List;

    .line 1855
    :cond_3
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1856
    .local v9, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v10

    if-eqz v10, :cond_4

    .line 1857
    move-object v0, v9

    .line 1858
    add-int/lit8 v1, v1, 0x1

    .line 1860
    .end local v9    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_4
    goto :goto_0

    .line 1862
    :cond_5
    if-eq v1, v8, :cond_6

    .line 1863
    return-void

    .line 1866
    :cond_6
    if-eqz p2, :cond_7

    .line 1867
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    move-object v7, p0

    move-wide v9, v4

    move v11, p1

    move-object v12, v2

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilities(Ljava/lang/String;JILjava/lang/String;)V

    goto :goto_1

    .line 1869
    :cond_7
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    sget v7, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    not-int v7, v7

    int-to-long v9, v7

    and-long/2addr v9, v4

    move-object v7, p0

    move v11, p1

    move-object v12, v2

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilities(Ljava/lang/String;JILjava/lang/String;)V

    .line 1872
    :goto_1
    return-void

    .line 1836
    .end local v3    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v4    # "features":J
    .end local v6    # "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    :cond_8
    :goto_2
    const-string v3, "CapabilityDiscModule"

    const-string v4, "exchangeCapabilitiesForVSH: mRegMan or mImsRegInfo is null"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1837
    return-void
.end method

.method public exchangeCapabilitiesForVSHOnRegi(ZI)V
    .locals 3
    .param p1, "enable"    # Z
    .param p2, "phoneId"    # I

    .line 3870
    nop

    .line 3871
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/16 v1, 0xe

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p2, v2, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 3870
    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 3873
    return-void
.end method

.method public getAllCapabilities(I)[Lcom/sec/ims/options/Capabilities;
    .locals 2
    .param p1, "phoneId"    # I

    .line 1972
    const-string v0, "CapabilityDiscModule"

    const-string v1, "getAllCapabilities:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1974
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1975
    const-string v1, "getAllCapabilities: CapabilityDiscoveryModule is disabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1976
    const/4 v0, 0x0

    return-object v0

    .line 1979
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getRcsUserCapabilities()Ljava/util/Collection;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Lcom/sec/ims/options/Capabilities;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/ims/options/Capabilities;

    return-object v0
.end method

.method public getAvailablePhoneId()I
    .locals 2

    .line 1457
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mAvailablePhoneId : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1458
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    return v0
.end method

.method public getCapabilities(II)Lcom/sec/ims/options/Capabilities;
    .locals 4
    .param p1, "id"    # I
    .param p2, "phoneId"    # I

    .line 1465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCapabilities: Capex list id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1467
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1468
    const/4 v0, 0x0

    return-object v0

    .line 1471
    :cond_0
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(I)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 1473
    .local v0, "capex":Lcom/sec/ims/options/Capabilities;
    if-eqz v0, :cond_1

    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1474
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCapabilities: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is expired. refresh it."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p2, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1475
    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {p0, v1, v2, p2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 1477
    :cond_1
    if-eqz v0, :cond_2

    .line 1478
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCapabilities: No need to refresh. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p2, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 1480
    :cond_2
    const-string v2, "getCapabilities: No need to refresh. capex is null."

    invoke-static {v1, p2, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1484
    :goto_0
    return-object v0
.end method

.method public getCapabilities(Lcom/sec/ims/util/ImsUri;JI)Lcom/sec/ims/options/Capabilities;
    .locals 16
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "features"    # J
    .param p4, "phoneId"    # I

    .line 1609
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCapabilities: feature "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p3}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CapabilityDiscModule"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1610
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCapabilities: uri "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1612
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_7

    if-nez v1, :cond_0

    move-wide/from16 v6, p2

    goto/16 :goto_2

    .line 1617
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v3

    sget-object v6, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v3, v6, :cond_1

    .line 1618
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1621
    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1622
    return-object v5

    .line 1625
    :cond_2
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v3

    .line 1627
    .local v3, "capex":Lcom/sec/ims/options/Capabilities;
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    invoke-static {v5}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1628
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/options/CapabilityConfig;->getDefaultDisc()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    .line 1629
    const-string v5, "getCapabilities: CAPABILITY DISCOVERY MECHANISM is off.Copy to OwnCapabilities"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1631
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->copyToOwnCapabilities(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 1632
    .local v4, "copyToOwn":Lcom/sec/ims/options/Capabilities;
    return-object v4

    .line 1635
    .end local v4    # "copyToOwn":Lcom/sec/ims/options/Capabilities;
    :cond_3
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    sget-object v7, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    .line 1636
    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I

    move-result v6

    int-to-long v8, v6

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getServiceAvailabilityInfoExpiry()I

    move-result v6

    int-to-long v10, v6

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1637
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapCacheExpiry()J

    move-result-wide v12

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getMsgcapvalidity()J

    move-result-wide v14

    .line 1635
    move-object v6, v3

    invoke-interface/range {v5 .. v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z

    move-result v5

    if-nez v5, :cond_6

    if-eqz v3, :cond_6

    .line 1638
    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v5

    if-eqz v5, :cond_5

    move-wide/from16 v6, p2

    invoke-virtual {v3, v6, v7}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(J)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_0

    .line 1642
    :cond_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getCapabilities: No need to refresh. "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 1638
    :cond_5
    move-wide/from16 v6, p2

    goto :goto_0

    .line 1635
    :cond_6
    move-wide/from16 v6, p2

    .line 1639
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getCapabilities: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " is missing capabilities. refresh it."

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1640
    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v2, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 1645
    :goto_1
    return-object v3

    .line 1612
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_7
    move-wide/from16 v6, p2

    .line 1613
    :goto_2
    const-string v3, "getCapabilities: failed"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1614
    return-object v5
.end method

.method public getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;
    .locals 17
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "phoneId"    # I

    .line 1721
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCapabilities: refreshType "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v14, "CapabilityDiscModule"

    invoke-static {v14, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1722
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCapabilities: uri "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1724
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_7

    if-nez v1, :cond_0

    move-object v4, v14

    goto/16 :goto_2

    .line 1729
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v3

    sget-object v6, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v3, v6, :cond_1

    .line 1730
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1733
    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    if-eqz v1, :cond_6

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_1

    .line 1737
    :cond_2
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v3

    .line 1739
    .local v3, "capex":Lcom/sec/ims/options/Capabilities;
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    invoke-static {v5}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1740
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/options/CapabilityConfig;->getDefaultDisc()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    .line 1741
    const-string v5, "getCapabilities: CAPABILITY DISCOVERY MECHANISM is off.Copy to OwnCapabilities"

    invoke-static {v14, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1743
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v1, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->copyToOwnCapabilities(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/options/Capabilities;

    move-result-object v5

    .line 1744
    .local v5, "copyToOwn":Lcom/sec/ims/options/Capabilities;
    return-object v5

    .line 1747
    .end local v5    # "copyToOwn":Lcom/sec/ims/options/Capabilities;
    :cond_3
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    .line 1748
    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I

    move-result v6

    int-to-long v8, v6

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getServiceAvailabilityInfoExpiry()I

    move-result v6

    int-to-long v10, v6

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1749
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapCacheExpiry()J

    move-result-wide v12

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getMsgcapvalidity()J

    move-result-wide v15

    .line 1747
    move-object v6, v3

    move-object/from16 v7, p2

    move-object v4, v14

    move-wide v14, v15

    invoke-interface/range {v5 .. v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z

    move-result v5

    const-string v6, "getCapabilities: "

    if-eqz v5, :cond_4

    .line 1750
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " is expired. refresh it."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1751
    const/4 v4, 0x6

    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v5

    invoke-virtual {v0, v4, v5, v2, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 1753
    :cond_4
    if-eqz v3, :cond_5

    .line 1754
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getCapabilities: No need to refresh. "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 1756
    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", No need to refresh. capex is null."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1760
    :goto_0
    return-object v3

    .line 1734
    .end local v3    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_6
    :goto_1
    return-object v5

    .line 1724
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_7
    move-object v4, v14

    .line 1725
    :goto_2
    const-string v3, "getCapabilities: failed"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1726
    return-object v5
.end method

.method public getCapabilities(Ljava/lang/String;JI)Lcom/sec/ims/options/Capabilities;
    .locals 17
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "features"    # J
    .param p4, "phoneId"    # I

    .line 1566
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCapabilities: feature "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p3}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CapabilityDiscModule"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1567
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getCapabilities: number "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1569
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_0

    .line 1570
    return-object v5

    .line 1573
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    const/4 v6, 0x1

    invoke-virtual {v3, v1, v6}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 1574
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    if-nez v3, :cond_1

    .line 1575
    const-string v6, "getCapabilities: uri is null"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1576
    return-object v5

    .line 1579
    :cond_1
    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1580
    return-object v5

    .line 1583
    :cond_2
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v5

    .line 1585
    .local v5, "capex":Lcom/sec/ims/options/Capabilities;
    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1586
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/options/CapabilityConfig;->getDefaultDisc()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_3

    .line 1587
    const-string v6, "getCapabilities: CAPABILITY DISCOVERY MECHANISM is off. Copy to OwnCapabilities"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1589
    invoke-direct {v0, v3, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->copyToOwnCapabilities(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 1590
    .local v4, "copyToOwn":Lcom/sec/ims/options/Capabilities;
    return-object v4

    .line 1593
    .end local v4    # "copyToOwn":Lcom/sec/ims/options/Capabilities;
    :cond_3
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    sget-object v8, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    .line 1595
    invoke-direct {v0, v5, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I

    move-result v7

    int-to-long v9, v7

    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->getServiceAvailabilityInfoExpiry()I

    move-result v7

    int-to-long v11, v7

    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1596
    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapCacheExpiry()J

    move-result-wide v13

    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->getMsgcapvalidity()J

    move-result-wide v15

    .line 1593
    move-object v7, v5

    invoke-interface/range {v6 .. v16}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z

    move-result v6

    if-nez v6, :cond_6

    if-eqz v5, :cond_6

    .line 1597
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v6

    if-eqz v6, :cond_5

    move-wide/from16 v6, p2

    invoke-virtual {v5, v6, v7}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(J)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_0

    .line 1602
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getCapabilities: No need to refresh. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v2, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 1597
    :cond_5
    move-wide/from16 v6, p2

    goto :goto_0

    .line 1593
    :cond_6
    move-wide/from16 v6, p2

    .line 1598
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getCapabilities: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " is missing capabilities. refresh it."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v2, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1600
    const/4 v4, 0x6

    const/4 v8, 0x0

    invoke-virtual {v0, v4, v8, v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 1605
    :goto_1
    return-object v5
.end method

.method public getCapabilities(Ljava/lang/String;Lcom/sec/ims/options/CapabilityRefreshType;ZI)Lcom/sec/ims/options/Capabilities;
    .locals 21
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "lazyQuery"    # Z
    .param p4, "phoneId"    # I

    .line 1489
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v12, p2

    move/from16 v13, p3

    move/from16 v14, p4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCapabilities: refreshType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", lazyQuery: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v15, "CapabilityDiscModule"

    invoke-static {v15, v14, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1490
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCapabilities: number "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v14, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1492
    const/16 v10, 0x8

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(I)V

    .line 1494
    invoke-direct {v0, v14}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 1495
    return-object v3

    .line 1498
    :cond_0
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkCapDiscoveryOption()Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_1

    .line 1499
    new-instance v2, Lcom/sec/ims/options/Capabilities;

    invoke-direct {v2}, Lcom/sec/ims/options/Capabilities;-><init>()V

    .line 1500
    .local v2, "dummyCapex":Lcom/sec/ims/options/Capabilities;
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_VIDEO:I

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_PRESENCE_DISCOVERY:I

    or-int/2addr v3, v5

    int-to-long v5, v3

    invoke-virtual {v2, v5, v6}, Lcom/sec/ims/options/Capabilities;->addFeature(J)V

    .line 1502
    invoke-virtual {v2, v4}, Lcom/sec/ims/options/Capabilities;->setAvailiable(Z)V

    .line 1503
    return-object v2

    .line 1506
    .end local v2    # "dummyCapex":Lcom/sec/ims/options/Capabilities;
    :cond_1
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkNeedParsing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1508
    .end local p1    # "number":Ljava/lang/String;
    .local v11, "number":Ljava/lang/String;
    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v1, v11, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    .line 1509
    .local v8, "uri":Lcom/sec/ims/util/ImsUri;
    if-nez v8, :cond_2

    .line 1510
    const-string v1, "getCapabilities: uri is null"

    invoke-static {v15, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1511
    return-object v3

    .line 1514
    :cond_2
    invoke-direct {v0, v8, v14}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1515
    return-object v3

    .line 1518
    :cond_3
    sget-object v1, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    if-eq v12, v1, :cond_4

    .line 1519
    const v1, 0x12010006

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",GETCAPA,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1520
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1519
    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1523
    :cond_4
    invoke-virtual {v0, v14}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v1

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v9

    .line 1525
    .local v9, "capex":Lcom/sec/ims/options/Capabilities;
    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1526
    invoke-virtual {v1, v14}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getDefaultDisc()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    .line 1527
    const-string v1, "getCapabilities: CAPABILITY DISCOVERY MECHANISM is off.Copy to OwnCapabilities"

    invoke-static {v15, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1529
    invoke-direct {v0, v8, v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->copyToOwnCapabilities(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/options/Capabilities;

    move-result-object v1

    .line 1530
    .local v1, "copyToOwn":Lcom/sec/ims/options/Capabilities;
    return-object v1

    .line 1533
    .end local v1    # "copyToOwn":Lcom/sec/ims/options/Capabilities;
    :cond_5
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    .line 1534
    invoke-direct {v0, v9, v14}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I

    move-result v2

    int-to-long v4, v2

    iget-object v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v14}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->getServiceAvailabilityInfoExpiry()I

    move-result v2

    int-to-long v6, v2

    iget-object v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1535
    invoke-virtual {v2, v14}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapCacheExpiry()J

    move-result-wide v16

    iget-object v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v14}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityConfig;->getMsgcapvalidity()J

    move-result-wide v18

    .line 1533
    move-object v2, v9

    move-object/from16 v3, p2

    move-object/from16 p1, v8

    move-object/from16 v20, v9

    .end local v8    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v9    # "capex":Lcom/sec/ims/options/Capabilities;
    .local v20, "capex":Lcom/sec/ims/options/Capabilities;
    .local p1, "uri":Lcom/sec/ims/util/ImsUri;
    move-wide/from16 v8, v16

    move v12, v10

    move-object/from16 v16, v11

    .end local v11    # "number":Ljava/lang/String;
    .local v16, "number":Ljava/lang/String;
    move-wide/from16 v10, v18

    invoke-interface/range {v1 .. v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z

    move-result v1

    const-string v2, "getCapabilities: "

    if-eqz v1, :cond_8

    .line 1536
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is expired. refresh it"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1538
    if-eqz v13, :cond_7

    .line 1539
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v1, v12, :cond_6

    .line 1540
    nop

    .line 1541
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v1

    move-object/from16 v3, p1

    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v0, v12, v1, v14, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v4, 0x7d0

    .line 1540
    invoke-virtual {v0, v1, v4, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    move-object/from16 v4, p2

    goto/16 :goto_0

    .line 1545
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_6
    move-object/from16 v3, p1

    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v1

    invoke-virtual {v0, v12, v1, v14, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    move-object/from16 v4, p2

    goto :goto_0

    .line 1549
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_7
    move-object/from16 v3, p1

    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    const/4 v1, 0x6

    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v2

    invoke-virtual {v0, v1, v2, v14, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    move-object/from16 v4, p2

    goto :goto_0

    .line 1552
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_8
    move-object/from16 v3, p1

    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    sget-object v1, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    move-object/from16 v4, p2

    if-eq v4, v1, :cond_9

    .line 1553
    const v1, 0x12010007

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",NOREF"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1555
    :cond_9
    if-eqz v20, :cond_a

    .line 1556
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCapabilities: No need to refresh. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v20 .. v20}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 1558
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", No need to refresh. capex is null."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v15, v14, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1562
    :goto_0
    return-object v20
.end method

.method public getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;
    .locals 24
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "features"    # J
    .param p5, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/options/CapabilityRefreshType;",
            "JI)[",
            "Lcom/sec/ims/options/Capabilities;"
        }
    .end annotation

    .line 1650
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v0, p0

    move-object/from16 v12, p2

    move/from16 v13, p5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCapabilities: refreshType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v14, "CapabilityDiscModule"

    invoke-static {v14, v13, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1651
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCapabilities: feature "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p3 .. p4}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v13, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1653
    const/4 v15, 0x0

    if-nez p1, :cond_0

    .line 1654
    const-string v1, "getCapabilities: uris is null."

    invoke-static {v14, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1655
    return-object v15

    .line 1657
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCapabilities: uris "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v13, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1659
    invoke-direct {v0, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1660
    return-object v15

    .line 1662
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v1

    .line 1663
    .local v10, "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v11, v1

    .line 1665
    .local v11, "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRcsProfile:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1666
    invoke-virtual {v1, v13}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getDefaultDisc()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 1667
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 1668
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    const-string v3, "getCapabilities: CAPABILITY DISCOVERY MECHANISM is off. Copy to OwnCapabilities"

    invoke-static {v14, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1669
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->copyToOwnCapabilities(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/options/Capabilities;

    move-result-object v3

    .line 1670
    .local v3, "copyToOwn":Lcom/sec/ims/options/Capabilities;
    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1671
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "copyToOwn":Lcom/sec/ims/options/Capabilities;
    goto :goto_0

    .line 1672
    :cond_2
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/sec/ims/options/Capabilities;

    invoke-interface {v11, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/sec/ims/options/Capabilities;

    return-object v1

    .line 1675
    :cond_3
    invoke-static/range {p5 .. p5}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    .line 1676
    .local v8, "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/sec/ims/util/ImsUri;

    .line 1677
    .local v6, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v6, :cond_9

    invoke-direct {v0, v6, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->blockOptionsToOwnUri(Lcom/sec/ims/util/ImsUri;I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1678
    goto :goto_1

    .line 1680
    :cond_4
    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v1

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v7

    .line 1681
    .local v7, "capex":Lcom/sec/ims/options/Capabilities;
    if-eqz v7, :cond_5

    .line 1682
    invoke-interface {v11, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1685
    :cond_5
    if-eqz v7, :cond_7

    move-wide/from16 v4, p3

    invoke-virtual {v7, v4, v5}, Lcom/sec/ims/options/Capabilities;->isFeatureAvailable(J)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1686
    invoke-direct {v0, v7, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I

    move-result v1

    int-to-long v2, v1

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1687
    invoke-virtual {v1, v13}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getServiceAvailabilityInfoExpiry()I

    move-result v1

    move-object/from16 v17, v10

    .end local v10    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v17, "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    int-to-long v9, v1

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1688
    invoke-virtual {v1, v13}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapCacheExpiry()J

    move-result-wide v18

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1689
    invoke-virtual {v1, v13}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityConfig;->getMsgcapvalidity()J

    move-result-wide v20

    .line 1686
    move-object v1, v8

    move-wide/from16 v22, v2

    move-object v2, v7

    move-object/from16 v3, p2

    move-wide/from16 v4, v22

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    .end local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "capex":Lcom/sec/ims/options/Capabilities;
    .local v22, "uri":Lcom/sec/ims/util/ImsUri;
    .local v23, "capex":Lcom/sec/ims/options/Capabilities;
    move-wide v6, v9

    move-object v10, v8

    const/4 v15, 0x6

    .end local v8    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .local v10, "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    move-wide/from16 v8, v18

    move-object v12, v10

    move-object/from16 v15, v17

    move-object/from16 v17, v11

    .end local v10    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v11    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .local v12, "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .local v15, "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v17, "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    move-wide/from16 v10, v20

    invoke-interface/range {v1 .. v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    .line 1701
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCapabilities: No need to refresh. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v23 .. v23}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v13, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_3

    .line 1685
    .end local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v15    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .end local v22    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v23    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v7    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v8    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .local v10, "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v11    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    :cond_7
    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move-object v12, v8

    move-object v15, v10

    move-object/from16 v17, v11

    .line 1690
    .end local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v8    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v10    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v11    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v15    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v22    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v23    # "capex":Lcom/sec/ims/options/Capabilities;
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCapabilities: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v22 .. v22}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is expired. refresh it"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v13, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1692
    const-string v1, "allow_list_capex"

    invoke-interface {v12, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1693
    move-object/from16 v1, v22

    .end local v22    # "uri":Lcom/sec/ims/util/ImsUri;
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-interface {v15, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1695
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v22    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_8
    move-object/from16 v1, v22

    .end local v22    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    const-string v2, "getCapabilities: list capex disabled, individual fetch requested."

    invoke-static {v14, v13, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1697
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v2

    const/4 v3, 0x6

    invoke-virtual {v0, v3, v2, v13, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 1703
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v23    # "capex":Lcom/sec/ims/options/Capabilities;
    :goto_3
    move-object v8, v12

    move-object v10, v15

    move-object/from16 v11, v17

    const/4 v15, 0x0

    move-object/from16 v12, p2

    goto/16 :goto_1

    .line 1677
    .end local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v15    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v8    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v10    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v11    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    :cond_9
    move-object v1, v6

    move-object v12, v8

    move-object v15, v10

    move-object/from16 v17, v11

    .end local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v8    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v10    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v11    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v15    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    const/4 v15, 0x0

    move-object/from16 v12, p2

    goto/16 :goto_1

    .line 1704
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v15    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v8    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v10    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v11    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    :cond_a
    move-object v12, v8

    move-object v15, v10

    move-object/from16 v17, v11

    .end local v8    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v10    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v11    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v15    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, v3, :cond_b

    .line 1705
    const-string v1, "getCapabilities: list subscribe requested."

    invoke-static {v14, v13, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1706
    const/16 v1, 0x21

    invoke-virtual {v0, v1, v13, v2, v15}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_4

    .line 1707
    :cond_b
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v3, :cond_c

    .line 1708
    const-string v1, "getCapabilities: individual fetch requested."

    invoke-static {v14, v13, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1709
    invoke-virtual/range {p2 .. p2}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v1

    .line 1710
    invoke-interface {v15, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 1709
    const/4 v3, 0x6

    invoke-virtual {v0, v3, v1, v13, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 1712
    :cond_c
    :goto_4
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_f

    .line 1713
    const-string v1, "capa_skip_notify_force_refresh_sync"

    invoke-interface {v12, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    sget-object v1, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_SYNC:Lcom/sec/ims/options/CapabilityRefreshType;

    move-object/from16 v2, p2

    move-object v3, v12

    .end local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .local v3, "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-ne v2, v1, :cond_e

    move-object/from16 v4, v17

    goto :goto_5

    .end local v3    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :cond_d
    move-object/from16 v2, p2

    move-object v3, v12

    .line 1717
    .end local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v3    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    :cond_e
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/sec/ims/options/Capabilities;

    move-object/from16 v4, v17

    .end local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .local v4, "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    invoke-interface {v4, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/sec/ims/options/Capabilities;

    return-object v1

    .line 1712
    .end local v3    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v4    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    :cond_f
    move-object/from16 v2, p2

    move-object v3, v12

    move-object/from16 v4, v17

    .line 1715
    .end local v12    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v17    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    .restart local v3    # "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .restart local v4    # "caplist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    :goto_5
    const/4 v1, 0x0

    return-object v1
.end method

.method public getCapabilitiesByContactId(Ljava/lang/String;Lcom/sec/ims/options/CapabilityRefreshType;I)[Lcom/sec/ims/options/Capabilities;
    .locals 10
    .param p1, "contactId"    # Ljava/lang/String;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "phoneId"    # I

    .line 1765
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCapabilitiesByContactId: contactId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", refreshType "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CapabilityDiscModule"

    invoke-static {v2, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1768
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_0

    .line 1769
    return-object v3

    .line 1772
    :cond_0
    const-string v0, "FORCE_CAPA_POLLING"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1773
    const/4 v0, 0x1

    invoke-direct {p0, v0, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->forcePoll(ZI)V

    .line 1774
    return-object v3

    .line 1777
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1780
    .local v0, "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/options/ContactCache;->getNumberlistByContactId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    .line 1782
    .local v9, "normalizedNubmerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v9, :cond_2

    .line 1784
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1785
    .local v4, "nornumber":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "tel:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 1786
    .local v5, "teluri":Lcom/sec/ims/util/ImsUri;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", teluri "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, p3, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1788
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1789
    .end local v4    # "nornumber":Ljava/lang/String;
    goto :goto_0

    .line 1791
    .end local v5    # "teluri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v6, v1

    move-object v3, p0

    move-object v4, v0

    move-object v5, p2

    move v8, p3

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;

    move-result-object v1

    return-object v1
.end method

.method public getCapabilitiesCache()Lcom/sec/internal/ims/options/CapabilitiesCache;
    .locals 1

    .line 2215
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    return-object v0
.end method

.method public getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;
    .locals 3
    .param p1, "phoneId"    # I

    .line 2219
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    monitor-enter v0

    .line 2220
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilitiesMapList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilitiesCache;

    monitor-exit v0

    return-object v1

    .line 2221
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method getLastSeen()I
    .locals 10

    .line 2152
    const-wide/16 v0, -0x1

    .line 2153
    .local v0, "lastSeen":J
    iget-wide v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const-string v3, "CapabilityDiscModule"

    if-gtz v2, :cond_0

    .line 2154
    iget-wide v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    goto :goto_0

    .line 2156
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 2157
    .local v4, "time":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "last active timestamp "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v6, Ljava/util/Date;

    iget-wide v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    invoke-direct {v6, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "Current Time Stamp "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 2158
    invoke-virtual {v6}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2157
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2159
    new-instance v2, Ljava/util/Date;

    iget-wide v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    invoke-direct {v2, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 2160
    .local v2, "d":Ljava/util/Date;
    iget-wide v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    sub-long v6, v4, v6

    const-wide/32 v8, 0xea60

    div-long/2addr v6, v8

    long-to-int v6, v6

    int-to-long v0, v6

    .line 2161
    const-wide/32 v6, 0xa8c0

    cmp-long v8, v0, v6

    if-gez v8, :cond_1

    move-wide v6, v0

    :cond_1
    move-wide v0, v6

    .line 2163
    .end local v2    # "d":Ljava/util/Date;
    .end local v4    # "time":J
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " last seen value "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2164
    long-to-int v2, v0

    return v2
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 362
    sget-object v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    return-object v0
.end method

.method public getOwnCapabilities()Lcom/sec/ims/options/Capabilities;
    .locals 1

    .line 2013
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities(I)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    return-object v0
.end method

.method public getOwnCapabilities(I)Lcom/sec/ims/options/Capabilities;
    .locals 7
    .param p1, "phoneId"    # I

    .line 2017
    const-string v0, "CapabilityDiscModule"

    const-string v1, "getOwnCapabilities:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2018
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 2019
    return-object v2

    .line 2022
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2023
    const-string v1, "getOwnCapabilities: dual rcs reg is true."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 2024
    :cond_1
    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    if-eq v1, p1, :cond_2

    .line 2025
    const-string v1, "getOwnCapabilities mAvailablePhoneId = ! phoneId"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2026
    return-object v2

    .line 2029
    :cond_2
    :goto_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 2031
    new-instance v1, Lcom/sec/ims/options/Capabilities;

    invoke-direct {v1}, Lcom/sec/ims/options/Capabilities;-><init>()V

    .line 2033
    .local v1, "own":Lcom/sec/ims/options/Capabilities;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->clone()Lcom/sec/ims/options/Capabilities;

    move-result-object v2

    move-object v1, v2

    .line 2034
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterServicesWithReg(I)Ljava/util/Set;

    move-result-object v2

    .line 2035
    .local v2, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v2, :cond_3

    .line 2036
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    .line 2037
    .local v3, "features":J
    invoke-direct {p0, v3, v4, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v5

    move-wide v3, v5

    .line 2038
    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithCallState(IJ)J

    move-result-wide v5

    move-wide v3, v5

    .line 2039
    invoke-virtual {v1, v3, v4}, Lcom/sec/ims/options/Capabilities;->setFeatures(J)V

    .line 2040
    invoke-virtual {v1, v3, v4}, Lcom/sec/ims/options/Capabilities;->setAvailableFeatures(J)V
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2044
    .end local v2    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v3    # "features":J
    :cond_3
    goto :goto_1

    .line 2042
    :catch_0
    move-exception v2

    .line 2043
    .local v2, "e":Ljava/lang/CloneNotSupportedException;
    invoke-virtual {v2}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 2045
    .end local v2    # "e":Ljava/lang/CloneNotSupportedException;
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getOwnCapabilities: feature="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", detail="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2046
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2045
    invoke-static {v0, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2048
    return-object v1
.end method

.method public getOwnCapabilitiesBase(I)Lcom/sec/ims/options/Capabilities;
    .locals 5
    .param p1, "phoneId"    # I

    .line 1987
    const-string v0, "CapabilityDiscModule"

    const-string v1, "getOwnCapabilitiesBase:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1988
    const/4 v1, 0x0

    .line 1989
    .local v1, "own":Lcom/sec/ims/options/Capabilities;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->checkModuleReady(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1991
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->clone()Lcom/sec/ims/options/Capabilities;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 1994
    goto :goto_0

    .line 1992
    :catch_0
    move-exception v2

    .line 1993
    .local v2, "e":Ljava/lang/CloneNotSupportedException;
    invoke-virtual {v2}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 1995
    .end local v2    # "e":Ljava/lang/CloneNotSupportedException;
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getOwnCapabilitiesBase: module is not ready, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1996
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1995
    invoke-static {v0, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1997
    return-object v1

    .line 2000
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 2003
    :try_start_1
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->clone()Lcom/sec/ims/options/Capabilities;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v2

    .line 2006
    goto :goto_1

    .line 2004
    :catch_1
    move-exception v2

    .line 2005
    .restart local v2    # "e":Ljava/lang/CloneNotSupportedException;
    invoke-virtual {v2}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 2007
    .end local v2    # "e":Ljava/lang/CloneNotSupportedException;
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getOwnCapabilitiesBase: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2009
    return-object v1
.end method

.method public getPhonebook()Lcom/sec/internal/ims/options/ContactCache;
    .locals 1

    .line 2211
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    return-object v0
.end method

.method public getPresenceModule()Lcom/sec/internal/ims/presence/PresenceModule;
    .locals 1

    .line 2225
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 3

    .line 367
    const-string/jumbo v0, "options"

    const-string/jumbo v1, "presence"

    const-string v2, "lastseen"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1377
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->handleIntent(Landroid/content/Intent;)V

    .line 1378
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 24
    .param p1, "msg"    # Landroid/os/Message;

    .line 1223
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    invoke-super/range {p0 .. p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 1224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: evt "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v12, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1226
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, v12, Landroid/os/Message;->what:I

    const/16 v2, 0xf

    if-eq v0, v2, :cond_0

    .line 1227
    const-string v0, "CapabilityDiscoveryModule disabled."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    return-void

    .line 1231
    :cond_0
    const/4 v13, 0x0

    .line 1233
    .local v13, "isAlwaysForce":Z
    iget v0, v12, Landroid/os/Message;->what:I

    const/16 v2, 0x21

    if-eq v0, v2, :cond_6

    const/16 v2, 0x28

    const/4 v3, 0x0

    if-eq v0, v2, :cond_5

    const/16 v2, 0x1f41

    if-eq v0, v2, :cond_4

    const/16 v2, 0x1f42

    if-eq v0, v2, :cond_4

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    .line 1353
    const-string v0, "handleMessage: Undefined message."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 1348
    :pswitch_0
    iget-object v0, v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceAvailabilityEventListenerWrapper:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;

    iget v1, v12, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->access$3000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;I)V

    .line 1350
    goto/16 :goto_3

    .line 1343
    :pswitch_1
    iget-object v0, v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceAvailabilityEventListenerWrapper:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;

    iget v1, v12, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->access$2900(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;I)V

    .line 1345
    goto/16 :goto_3

    .line 1338
    :pswitch_2
    iget-object v0, v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceAvailabilityEventListenerWrapper:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;

    iget v1, v12, Landroid/os/Message;->arg1:I

    iget-object v2, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;->access$2800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$ServiceAvailabilityEventListenerWrapper;ILjava/lang/String;)V

    .line 1340
    goto/16 :goto_3

    .line 1239
    :pswitch_3
    iget v0, v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    invoke-direct {v11, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->deleteNonRcsDataFromContactDB(I)V

    .line 1240
    goto/16 :goto_3

    .line 1322
    :pswitch_4
    iget v0, v12, Landroid/os/Message;->arg1:I

    invoke-direct {v11, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendRCSCInfoToHQM(I)V

    .line 1323
    goto/16 :goto_3

    .line 1318
    :pswitch_5
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->ddsChangedCheckRcsSwitch()V

    .line 1319
    goto/16 :goto_3

    .line 1314
    :pswitch_6
    iget v0, v12, Landroid/os/Message;->arg1:I

    iget-object v1, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v11, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exchangeCapabilitiesForVSH(IZ)V

    .line 1315
    goto/16 :goto_3

    .line 1334
    :pswitch_7
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onRetrySyncContact()V

    .line 1335
    goto/16 :goto_3

    .line 1330
    :pswitch_8
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onBootCompleted()V

    .line 1331
    goto/16 :goto_3

    .line 1310
    :pswitch_9
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onUserSwitched()V

    .line 1311
    goto/16 :goto_3

    .line 1306
    :pswitch_a
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/Mno;

    invoke-direct {v11, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->_syncContact(Lcom/sec/internal/ims/util/Mno;)V

    .line 1307
    goto/16 :goto_3

    .line 1251
    :pswitch_b
    iget v0, v12, Landroid/os/Message;->arg1:I

    invoke-direct {v11, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onOwnCapabilitiesChanged(I)V

    .line 1252
    goto/16 :goto_3

    .line 1288
    :pswitch_c
    iget v0, v12, Landroid/os/Message;->arg2:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVT_LAZY_CAPABILITIES_QUERY: refreshtype = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v12, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1289
    invoke-static {}, Lcom/sec/ims/options/CapabilityRefreshType;->values()[Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v0

    iget v1, v12, Landroid/os/Message;->arg1:I

    aget-object v0, v0, v1

    sget-object v1, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    move v13, v2

    .line 1291
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/ImsUri;

    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_LAZY:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    iget v2, v12, Landroid/os/Message;->arg2:I

    invoke-direct {v11, v0, v1, v13, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)Z

    .line 1293
    goto/16 :goto_3

    .line 1282
    :pswitch_d
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1283
    .local v0, "pId":I
    invoke-direct {v11, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->loadConfig(I)V

    .line 1284
    invoke-direct {v11, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onImsSettingsUpdate(I)V

    .line 1285
    goto/16 :goto_3

    .line 1243
    .end local v0    # "pId":I
    :pswitch_e
    iget v0, v12, Landroid/os/Message;->arg2:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVT_REQUEST_CAPABILITIES: refreshtype = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v12, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1244
    invoke-static {}, Lcom/sec/ims/options/CapabilityRefreshType;->values()[Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v0

    iget v1, v12, Landroid/os/Message;->arg1:I

    aget-object v0, v0, v1

    sget-object v1, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne v0, v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    move v13, v2

    .line 1246
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/util/ImsUri;

    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    iget v2, v12, Landroid/os/Message;->arg2:I

    invoke-direct {v11, v0, v1, v13, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)Z

    .line 1248
    goto/16 :goto_3

    .line 1255
    :pswitch_f
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget v1, v12, Landroid/os/Message;->arg1:I

    if-ne v1, v2, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    :goto_2
    invoke-virtual {v11, v0, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    .line 1256
    goto/16 :goto_3

    .line 1267
    :pswitch_10
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v14, v0

    check-cast v14, Landroid/os/Bundle;

    .line 1268
    .local v14, "b":Landroid/os/Bundle;
    const-string v0, "URIS"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v15

    .line 1269
    .local v15, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const-string v0, "PIDF"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1270
    .local v16, "pidf":Ljava/lang/String;
    const-string v0, "FEATURES"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v17

    .line 1271
    .local v17, "features":J
    const-string v0, "PHONEID"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 1272
    .local v19, "phoneId":I
    const-string v0, "LASTSEEN"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 1273
    .local v10, "lastSeen":I
    const-string v0, "EXTFEATURE"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 1274
    .local v20, "extFetaure":Ljava/lang/String;
    const-string v0, "ISTOKENUSED"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v21

    .line 1275
    .local v21, "isTokenUsed":Z
    const-string v0, "PAID"

    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v22

    .line 1276
    .local v22, "paidList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: lastSeen "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1277
    invoke-static {}, Lcom/sec/internal/ims/options/CapExResult;->values()[Lcom/sec/internal/ims/options/CapExResult;

    move-result-object v0

    iget v1, v12, Landroid/os/Message;->arg1:I

    aget-object v4, v0, v1

    move-object/from16 v0, p0

    move-object v1, v15

    move-wide/from16 v2, v17

    move-object/from16 v5, v16

    move v6, v10

    move-object/from16 v7, v22

    move/from16 v8, v19

    move/from16 v9, v21

    move/from16 v23, v10

    .end local v10    # "lastSeen":I
    .local v23, "lastSeen":I
    move-object/from16 v10, v20

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onUpdateCapabilities(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;ILjava/util/List;IZLjava/lang/String;)V

    .line 1279
    goto :goto_3

    .line 1259
    .end local v14    # "b":Landroid/os/Bundle;
    .end local v15    # "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v16    # "pidf":Ljava/lang/String;
    .end local v17    # "features":J
    .end local v19    # "phoneId":I
    .end local v20    # "extFetaure":Ljava/lang/String;
    .end local v21    # "isTokenUsed":Z
    .end local v22    # "paidList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v23    # "lastSeen":I
    :pswitch_11
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v11, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestInitialCapabilitiesQuery(I)V

    .line 1260
    goto :goto_3

    .line 1263
    :pswitch_12
    invoke-direct {v11, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->onContactChanged(Z)V

    .line 1264
    goto :goto_3

    .line 1235
    :pswitch_13
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, v11, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    invoke-direct {v11, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->poll(ZI)V

    .line 1236
    goto :goto_3

    .line 1303
    :cond_4
    goto :goto_3

    .line 1326
    :cond_5
    invoke-direct {v11, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateMsgAppInfo(Z)V

    .line 1327
    goto :goto_3

    .line 1296
    :cond_6
    iget-object v0, v12, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    iget v2, v12, Landroid/os/Message;->arg1:I

    invoke-direct {v11, v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestCapabilityExchange(Ljava/util/List;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)I

    .line 1297
    nop

    .line 1356
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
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
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x32
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public handleModuleChannelRequest(Landroid/os/Message;)V
    .locals 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 1360
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x1f41

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v0, v1, :cond_1

    const/16 v1, 0x1f42

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1366
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->disableFeature(JZ)V

    .line 1367
    invoke-virtual {p0, p1, v3, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendModuleResponse(Landroid/os/Message;ILjava/lang/Object;)V

    .line 1368
    goto :goto_0

    .line 1362
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->enableFeature(JZ)V

    .line 1363
    invoke-virtual {p0, p1, v3, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendModuleResponse(Landroid/os/Message;ILjava/lang/Object;)V

    .line 1364
    nop

    .line 1373
    :goto_0
    return-void
.end method

.method public hasVideoOwnCapability()Z
    .locals 1

    .line 2207
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mHasVideoOwn:Z

    return v0
.end method

.method public init()V
    .locals 6

    .line 438
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 439
    const-string v0, "CapabilityDiscModule"

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "BackgroundHandler"

    const/16 v3, 0xa

    invoke-direct {v1, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 443
    .local v1, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 444
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mBackgroundHandler:Landroid/os/Handler;

    .line 446
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "CapaModule"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 447
    .local v2, "moduleThread":Landroid/os/HandlerThread;
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 448
    new-instance v3, Landroid/os/Handler;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mModuleHandler:Landroid/os/Handler;

    .line 450
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->loadCapabilityStorage()V

    .line 452
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->loadPollTimestamp()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    .line 453
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->loadUserLastActiveTimeStamp()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    .line 455
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "init: last pollTimestamp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    return-void
.end method

.method public isConfigured()Z
    .locals 1

    .line 3518
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfigured:Z

    return v0
.end method

.method public isOwnInfoPublished()Z
    .locals 3

    .line 3522
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/PresenceModule;->isOwnCapPublished()Z

    move-result v0

    .line 3523
    .local v0, "isPublished":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isOwnInfoPublished: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CapabilityDiscModule"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3524
    return v0
.end method

.method public synthetic lambda$fillPollingList$0$CapabilityDiscoveryModule(IZ)V
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "addAll"    # Z

    .line 2841
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    if-nez v0, :cond_0

    .line 2842
    const-string v0, "fillPollingList: CapabilitiesCache is null"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2843
    return-void

    .line 2845
    :cond_0
    const-string v0, "fillPollingList"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2847
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getCapabilities()Ljava/util/Collection;

    move-result-object v0

    .line 2848
    .local v0, "capexList":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/options/Capabilities;>;"
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/options/Capabilities;

    .line 2850
    .local v3, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    .line 2851
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "skip, there is no contactId in capex for uri: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2852
    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2851
    invoke-static {v1, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2853
    goto :goto_0

    .line 2855
    :cond_1
    if-nez p2, :cond_2

    .line 2856
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-direct {p0, v3, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapInfoExpiry(Lcom/sec/ims/options/Capabilities;I)I

    move-result v5

    int-to-long v5, v5

    invoke-interface {v4, v3, v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needPoll(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2857
    :cond_2
    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {p0, v4, v5, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updatePollList(Lcom/sec/ims/util/ImsUri;ZI)Z
    :try_end_0
    .catch Ljava/util/ConcurrentModificationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2859
    .end local v3    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_3
    goto :goto_0

    .line 2862
    .end local v0    # "capexList":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/options/Capabilities;>;"
    :cond_4
    goto :goto_1

    .line 2860
    :catch_0
    move-exception v0

    .line 2861
    .local v0, "e":Ljava/util/ConcurrentModificationException;
    invoke-virtual {v0}, Ljava/util/ConcurrentModificationException;->printStackTrace()V

    .line 2863
    .end local v0    # "e":Ljava/util/ConcurrentModificationException;
    :goto_1
    return-void
.end method

.method protected notifyCapabilitiesChanged(Ljava/util/List;Lcom/sec/ims/options/Capabilities;I)V
    .locals 2
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/options/Capabilities;",
            "I)V"
        }
    .end annotation

    .line 3058
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$10;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;ILjava/util/List;Lcom/sec/ims/options/Capabilities;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3101
    return-void
.end method

.method protected notifyOwnCapabilitiesChanged(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3023
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$9;-><init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3055
    return-void
.end method

.method public onCallStateChanged(ILjava/util/List;)V
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;",
            ">;)V"
        }
    .end annotation

    .line 1017
    .local p2, "calls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processCallStateChanged(ILjava/util/concurrent/CopyOnWriteArrayList;)V

    .line 1018
    return-void
.end method

.method public onConfigured(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 462
    const-string v0, "CapabilityDiscModule"

    const-string v1, "onConfigured"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 463
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processConfigured(I)V

    .line 464
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 931
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 932
    const-string v0, "CapabilityDiscModule"

    const-string v1, "onDeregistered"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processDeregistered(Lcom/sec/ims/ImsRegistration;)V

    .line 938
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRegistrationSupported(Lcom/sec/ims/ImsRegistration;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 942
    const/16 v0, 0x33

    .line 943
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    const/4 v2, 0x0

    .line 942
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 945
    :cond_0
    return-void
.end method

.method public onDeregistering(Lcom/sec/ims/ImsRegistration;)V
    .locals 5
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 949
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistering(Lcom/sec/ims/ImsRegistration;)V

    .line 950
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 951
    .local v0, "phoneId":I
    const-string v1, "CapabilityDiscModule"

    const-string v2, "onDeregistering"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 953
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->isShuttingDown()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 955
    iget-wide v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 956
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    .line 958
    :cond_0
    iget-wide v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->saveUserLastActiveTimeStamp(J)V

    .line 960
    :cond_1
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 961
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 962
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->triggerCapexForIncallRegiDeregi(ILcom/sec/ims/ImsRegistration;)V

    .line 964
    :cond_2
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyOwnCapabilitiesChanged(I)V

    .line 966
    :cond_3
    return-void
.end method

.method public onImsConifgChanged(ILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "dmUri"    # Ljava/lang/String;

    .line 1382
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onChange: config changed : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1383
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(ILjava/lang/Object;)V

    .line 1384
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1385
    return-void
.end method

.method public onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V
    .locals 9
    .param p1, "event"    # Lcom/sec/internal/ims/net/NetworkEvent;
    .param p2, "phoneId"    # I

    .line 608
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNetworkChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 610
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 611
    const-string v0, "onNetworkChanged: dual rcs is true."

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 612
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    if-eq v0, p2, :cond_1

    .line 613
    const-string v0, "onNetworkChanged mAvailablePhoneId = ! phoneId"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 614
    return-void

    .line 617
    :cond_1
    :goto_0
    iget v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    .line 618
    .local v0, "networkclass":I
    const/4 v2, 0x1

    .line 620
    .local v2, "doUpdate":Z
    iget v3, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-nez v3, :cond_2

    iget-boolean v3, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    if-eqz v3, :cond_3

    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    if-eqz v3, :cond_4

    iget v3, v3, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    iget v4, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-ne v3, v4, :cond_4

    .line 623
    :cond_3
    return-void

    .line 625
    :cond_4
    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkClass:I

    if-ne v3, v0, :cond_5

    .line 626
    const/4 v2, 0x0

    .line 629
    :cond_5
    iget-boolean v3, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isWifiConnected:Z

    if-eqz v3, :cond_7

    .line 630
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v3

    if-eqz v3, :cond_6

    iget v3, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    if-nez v3, :cond_7

    .line 631
    :cond_6
    const/16 v3, 0x12

    iput v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    goto :goto_1

    .line 633
    :cond_7
    iget v3, p1, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    iput v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    .line 636
    :goto_1
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkEvent:Lcom/sec/internal/ims/net/NetworkEvent;

    .line 637
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkClass:I

    .line 638
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 639
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_8

    if-eqz v2, :cond_8

    .line 641
    const/4 v1, 0x1

    invoke-virtual {p0, p2, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    goto :goto_4

    .line 642
    :cond_8
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 643
    const-string v4, "onNetworkChanged: setOwnCapabilities(false) is called"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_c

    .line 645
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    const/4 v6, 0x2

    if-ge v4, v6, :cond_b

    .line 646
    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    invoke-static {v6, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isRcsEnabledinSettings(Landroid/content/Context;I)Z

    move-result v6

    .line 648
    .local v6, "rcsEnabled":Z
    if-nez v6, :cond_9

    .line 649
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onNetworkChanged: rcs switch of sim "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " is off."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    goto :goto_3

    .line 653
    :cond_9
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 654
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 655
    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    .line 645
    .end local v6    # "rcsEnabled":Z
    :cond_a
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .end local v4    # "i":I
    :cond_b
    goto :goto_4

    .line 659
    :cond_c
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 660
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 661
    invoke-virtual {p0, p2, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    .line 665
    :cond_d
    :goto_4
    return-void
.end method

.method public onPackageUpdated(Ljava/lang/String;)V
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;

    .line 599
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 600
    const-string v0, "CapabilityDiscModule"

    const-string v1, "onPackageUpdated: invalid packageName"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    return-void

    .line 603
    :cond_0
    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendEmptyMessage(I)Z

    .line 604
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 18
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 692
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 694
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    .line 696
    .local v2, "phoneId":I
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 697
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    iput v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    .line 698
    iget v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    const/4 v5, -0x1

    if-ne v3, v5, :cond_1

    iput v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    goto :goto_0

    .line 700
    :cond_0
    iput v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mAvailablePhoneId:I

    .line 703
    :cond_1
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onRegistered: RAT = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getRegiRat()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", Services = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 704
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 703
    const-string v5, "CapabilityDiscModule"

    invoke-static {v5, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 706
    const-string/jumbo v3, "presence"

    invoke-virtual {v1, v3}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v6

    const-string/jumbo v7, "options"

    if-nez v6, :cond_2

    .line 707
    invoke-virtual {v1, v7}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 708
    const-string v3, "onRegistered: there is no presence and options in service list, return"

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    return-void

    .line 711
    :cond_2
    invoke-static {v2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    if-nez v6, :cond_3

    .line 712
    const-string v3, "onRegistered: getRcsStrategy is null, return"

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 713
    return-void

    .line 716
    :cond_3
    invoke-static {v2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    invoke-interface {v6, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkImsiBasedRegi(Lcom/sec/ims/ImsRegistration;)Z

    move-result v6

    .line 717
    .local v6, "isImsiBasedRegi":Z
    if-eqz v6, :cond_4

    .line 718
    return-void

    .line 722
    :cond_4
    const/16 v8, 0x32

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    .line 723
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-static {v9, v2, v10}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    .line 722
    invoke-virtual {v0, v8, v2, v4, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 725
    iput v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    .line 731
    const/4 v8, 0x1

    .line 732
    .local v8, "doPublish":Z
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 733
    invoke-virtual {v1, v3}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_5

    .line 734
    const/4 v8, 0x0

    .line 735
    const-string v9, "onRegistered: do not publish, Presence is not registered."

    invoke-static {v5, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 736
    :cond_5
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 737
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastCapExResult:Lcom/sec/internal/ims/options/CapExResult;

    sget-object v10, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/CapExResult;

    if-eq v9, v10, :cond_a

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 738
    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_6

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v9}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_6
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v9}, Lcom/sec/internal/ims/presence/PresenceModule;->isOwnCapPublished()Z

    move-result v9

    if-eqz v9, :cond_a

    .line 739
    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->hasRcsService()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 741
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/options/Capabilities;

    invoke-virtual {v9}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v9

    .line 742
    .local v9, "newFeature":J
    iget-wide v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOldFeature:J

    cmp-long v11, v11, v9

    if-eqz v11, :cond_8

    .line 743
    iput-wide v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOldFeature:J

    .line 744
    const/4 v8, 0x1

    .line 745
    const-string v11, "onRegistered: do publish, service list is same,but different Features.(KOR RCS only)"

    invoke-static {v5, v2, v11}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 748
    :cond_8
    const/4 v8, 0x0

    .line 749
    const-string v11, "onRegistered: do not publish, service list & feature list are same."

    invoke-static {v5, v2, v11}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 751
    .end local v9    # "newFeature":J
    :goto_1
    goto :goto_2

    .line 752
    :cond_9
    const/4 v8, 0x0

    .line 753
    const-string v9, "onRegistered: do not publish, service list is same."

    invoke-static {v5, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 756
    :cond_a
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v9

    const-string v10, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v9, v2, v10}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 757
    invoke-virtual {v9}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    .line 758
    const-string v10, "JanskyPhase2"

    invoke-virtual {v10}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v10

    .line 757
    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_b

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 758
    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_b

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v9, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v9}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v9

    if-eqz v9, :cond_b

    .line 759
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getExtImpuList()Ljava/util/List;

    move-result-object v9

    .line 760
    .local v9, "oldJanskyLines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/ims/settings/ImsProfile;->getExtImpuList()Ljava/util/List;

    move-result-object v10

    .line 762
    .local v10, "newJanskyLines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v9, :cond_b

    if-eqz v10, :cond_b

    .line 763
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onRegistered: oldJanskyLines = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", newJanskyLines = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 764
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 763
    invoke-static {v5, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    invoke-interface {v10, v9}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b

    .line 766
    const/4 v8, 0x1

    .line 767
    const-string v11, "onRegistered: do publish, Jansky active lines changed."

    invoke-static {v5, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v11, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->stopRetryPublishTimer(I)V

    .line 775
    .end local v9    # "oldJanskyLines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "newJanskyLines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_b
    :goto_3
    invoke-static {v2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v9

    iget-object v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    .line 776
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/ims/ImsRegistration;

    .line 775
    invoke-interface {v9, v10, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needUnpublish(Lcom/sec/ims/ImsRegistration;Lcom/sec/ims/ImsRegistration;)Z

    move-result v9

    .line 778
    .local v9, "needUnpublish":Z
    move-object/from16 v10, p1

    .line 779
    .local v10, "imsRegInfo":Lcom/sec/ims/ImsRegistration;
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 781
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    .line 782
    .local v11, "impu":Lcom/sec/ims/util/ImsUri;
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v12

    sget-object v13, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v12, v11, v13}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v12

    iput-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 784
    invoke-static {v2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v12

    const-string/jumbo v13, "use_sipuri_for_urigenerator"

    invoke-interface {v12, v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 785
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_d

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/sec/ims/util/NameAddr;

    .line 786
    .local v13, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v13}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v14

    sget-object v15, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v14, v15, :cond_c

    .line 787
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v12

    invoke-virtual {v13}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    sget-object v15, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v12, v14, v15}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v12

    iput-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 788
    goto :goto_5

    .line 790
    .end local v13    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_c
    goto :goto_4

    .line 792
    :cond_d
    :goto_5
    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    iget-object v13, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/options/ContactCache;->setUriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)V

    .line 794
    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v13

    invoke-interface {v12, v13}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceList(I)Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 795
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_f

    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/CapabilityConfig;->getDefaultDisc()I

    move-result v3

    const/4 v12, 0x2

    if-eq v3, v12, :cond_f

    .line 796
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/OptionsModule;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_f

    .line 797
    const-string v3, "Presence is not enabled in the IMS profile. Fallbacks to OPTIONS."

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_e

    .line 800
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/options/CapabilityConfig;->setUsePresence(Z)V

    .line 802
    :cond_e
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    invoke-virtual {v3, v2, v12}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 806
    :cond_f
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v3, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/options/Capabilities;

    .line 807
    .local v3, "ownCap":Lcom/sec/ims/options/Capabilities;
    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v13, "enable_rcs_extensions"

    invoke-static {v12, v2, v13, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_12

    .line 809
    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    const-string v13, "iari_app_association"

    invoke-virtual {v12, v13, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v12

    .line 811
    .local v12, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v12}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v13

    .line 812
    .local v13, "allEntries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    invoke-interface {v13}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_6
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_11

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    .line 813
    .local v15, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/sec/internal/tapi/service/extension/utils/ValidationHelper;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move/from16 v16, v6

    .end local v6    # "isImsiBasedRegi":Z
    .local v16, "isImsiBasedRegi":Z
    const-string v6, ":"

    move-object/from16 v17, v11

    .end local v11    # "impu":Lcom/sec/ims/util/ImsUri;
    .local v17, "impu":Lcom/sec/ims/util/ImsUri;
    const-string v11, "%3A"

    invoke-virtual {v4, v6, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 814
    .local v4, "extFeature":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_10

    const-string v6, "default-tag"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_10

    .line 815
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "extension feature iari: "

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    invoke-virtual {v3, v4}, Lcom/sec/ims/options/Capabilities;->addExtFeature(Ljava/lang/String;)V

    .line 818
    .end local v4    # "extFeature":Ljava/lang/String;
    .end local v15    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    :cond_10
    move/from16 v6, v16

    move-object/from16 v11, v17

    const/4 v4, 0x0

    goto :goto_6

    .line 812
    .end local v16    # "isImsiBasedRegi":Z
    .end local v17    # "impu":Lcom/sec/ims/util/ImsUri;
    .restart local v6    # "isImsiBasedRegi":Z
    .restart local v11    # "impu":Lcom/sec/ims/util/ImsUri;
    :cond_11
    move/from16 v16, v6

    move-object/from16 v17, v11

    .end local v6    # "isImsiBasedRegi":Z
    .end local v11    # "impu":Lcom/sec/ims/util/ImsUri;
    .restart local v16    # "isImsiBasedRegi":Z
    .restart local v17    # "impu":Lcom/sec/ims/util/ImsUri;
    goto :goto_7

    .line 807
    .end local v12    # "sp":Landroid/content/SharedPreferences;
    .end local v13    # "allEntries":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    .end local v16    # "isImsiBasedRegi":Z
    .end local v17    # "impu":Lcom/sec/ims/util/ImsUri;
    .restart local v6    # "isImsiBasedRegi":Z
    .restart local v11    # "impu":Lcom/sec/ims/util/ImsUri;
    :cond_12
    move/from16 v16, v6

    move-object/from16 v17, v11

    .line 820
    .end local v6    # "isImsiBasedRegi":Z
    .end local v11    # "impu":Lcom/sec/ims/util/ImsUri;
    .restart local v16    # "isImsiBasedRegi":Z
    .restart local v17    # "impu":Lcom/sec/ims/util/ImsUri;
    :goto_7
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getOwnNumber()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    if-eqz v4, :cond_13

    .line 821
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getOwnNumber()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/ims/options/Capabilities;->setNumber(Ljava/lang/String;)V

    .line 822
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11, v6}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    .line 823
    .local v4, "ownUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v4, :cond_14

    .line 824
    invoke-virtual {v3, v4}, Lcom/sec/ims/options/Capabilities;->setUri(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_8

    .line 826
    .end local v4    # "ownUri":Lcom/sec/ims/util/ImsUri;
    :cond_13
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getImpi()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_14

    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    if-ne v4, v11, :cond_14

    .line 827
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getImpi()Ljava/lang/String;

    move-result-object v4

    .line 828
    .local v4, "mPrivateUserId":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->extractMsisdnFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 829
    .local v11, "impi":Ljava/lang/String;
    invoke-virtual {v3, v11}, Lcom/sec/ims/options/Capabilities;->setNumber(Ljava/lang/String;)V

    .line 830
    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13, v6}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    .line 831
    .local v12, "ownUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v12, :cond_15

    .line 832
    invoke-virtual {v3, v12}, Lcom/sec/ims/options/Capabilities;->setUri(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_9

    .line 826
    .end local v4    # "mPrivateUserId":Ljava/lang/String;
    .end local v11    # "impi":Ljava/lang/String;
    .end local v12    # "ownUri":Lcom/sec/ims/util/ImsUri;
    :cond_14
    :goto_8
    nop

    .line 835
    :cond_15
    :goto_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onRegistered: own number: "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 836
    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    if-eqz v4, :cond_16

    .line 837
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onRegistered: own uri: "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 839
    :cond_16
    invoke-virtual {v3, v6}, Lcom/sec/ims/options/Capabilities;->setAvailiable(Z)V

    .line 840
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Lcom/sec/ims/options/Capabilities;->setTimestamp(Ljava/util/Date;)V

    .line 841
    invoke-virtual {v3, v2}, Lcom/sec/ims/options/Capabilities;->setPhoneId(I)V

    .line 842
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v4, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 844
    invoke-static {v2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->startServiceBasedOnOmaDmNodes(I)V

    .line 846
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    .line 847
    .local v4, "imsHandle":I
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v11, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetwork(I)I

    move-result v11

    iput v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    .line 849
    const/4 v11, 0x5

    if-eqz v9, :cond_17

    .line 850
    const-string v7, "onRegistered : need unpublish, invoke presenceModule to trigger unpublish"

    invoke-static {v5, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 852
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_19

    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v5

    if-eqz v5, :cond_19

    .line 853
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v11, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(ILjava/lang/Object;)V

    .line 854
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->unpublish(I)V

    goto :goto_a

    .line 856
    :cond_17
    if-nez v8, :cond_18

    invoke-virtual {v10, v7}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_19

    .line 857
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v7

    const-string v12, "DSDS_DI"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_19

    .line 858
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v7

    if-eqz v7, :cond_19

    .line 859
    :cond_18
    const-string v7, "onRegistered : need PUBLISH, expecting EVT_SET_OWN_CAPABILITIES(5) after this"

    invoke-static {v5, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 863
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v11, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(ILjava/lang/Object;)V

    .line 864
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v0, v11, v7, v7, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v11, 0x3e8

    invoke-virtual {v0, v5, v11, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 868
    :cond_19
    :goto_a
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->hasMessages(I)Z

    move-result v5

    if-nez v5, :cond_1b

    .line 869
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1b

    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 870
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingPeriod()I

    move-result v5

    if-eqz v5, :cond_1b

    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 871
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingRate()I

    move-result v5

    if-eqz v5, :cond_1b

    .line 872
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    .line 873
    .local v5, "current":Ljava/util/Date;
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->getPollingPeriod()I

    move-result v7

    mul-int/lit16 v7, v7, 0x3e8

    .line 874
    .local v7, "period":I
    iget-wide v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mLastPollTimestamp:J

    int-to-long v13, v7

    add-long/2addr v11, v13

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v13

    sub-long/2addr v11, v13

    .line 875
    .local v11, "delay":J
    const-wide/16 v13, 0x0

    cmp-long v13, v11, v13

    if-lez v13, :cond_1a

    .line 876
    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v0, v6, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 877
    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->startPollingTimer(J)V

    goto :goto_b

    .line 879
    :cond_1a
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-virtual {v0, v6, v13}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 884
    .end local v5    # "current":Ljava/util/Date;
    .end local v7    # "period":I
    .end local v11    # "delay":J
    :cond_1b
    :goto_b
    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    if-eqz v5, :cond_1c

    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 885
    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->triggerCapexForIncallRegiDeregi(ILcom/sec/ims/ImsRegistration;)V

    .line 887
    :cond_1c
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 10
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 406
    const-string v0, "CapabilityDiscModule"

    const-string v1, "onServiceSwitched: "

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 408
    const-string/jumbo v1, "presence"

    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    if-ne v1, v3, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    .line 409
    .local v1, "isPresenceOn":Z
    :goto_0
    const-string/jumbo v5, "options"

    invoke-virtual {p2, v5}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v3, :cond_1

    move v5, v3

    goto :goto_1

    :cond_1
    move v5, v2

    .line 410
    .local v5, "isOptionsOn":Z
    :goto_1
    const/4 v6, 0x0

    .line 412
    .local v6, "isChanged":Z
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceSwitchOnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eq v7, v1, :cond_2

    .line 413
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceSwitchOnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    const/4 v6, 0x1

    .line 415
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onServiceSwitched: presence changed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 417
    :cond_2
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsSwitchOnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eq v7, v5, :cond_3

    .line 418
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsSwitchOnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    const/4 v6, 0x1

    .line 420
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onServiceSwitched: options changed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 423
    :cond_3
    if-eqz v6, :cond_5

    .line 424
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceSwitchOnList:Ljava/util/Map;

    invoke-interface {v0, v4}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsSwitchOnList:Ljava/util/Map;

    invoke-interface {v0, v4}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 425
    iput-boolean v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilityModuleOn:Z

    .line 426
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->stop()V

    goto :goto_2

    .line 428
    :cond_4
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilityModuleOn:Z

    if-nez v0, :cond_5

    .line 429
    iput-boolean v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilityModuleOn:Z

    .line 430
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->start()V

    .line 434
    :cond_5
    :goto_2
    return-void
.end method

.method public onSimChanged(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1001
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "onSimChanged: clear cache and init poll timer"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1002
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->clearCapabilitiesCache(I)V

    .line 1003
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mInitialQuery:Z

    .line 1005
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1006
    const-string/jumbo v1, "onSimChanged: isRunning() is false."

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1007
    return-void

    .line 1010
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->isReadyToRequest(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1011
    const/4 v0, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessage(Landroid/os/Message;)Z

    .line 1013
    :cond_1
    return-void
.end method

.method public registerListener(Lcom/sec/ims/options/ICapabilityServiceEventListener;I)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/options/ICapabilityServiceEventListener;
    .param p2, "phoneId"    # I

    .line 1388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "registerListener: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1389
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1390
    .local v0, "eventListener":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/options/ICapabilityServiceEventListener;>;"
    if-eqz v0, :cond_1

    .line 1391
    monitor-enter v0

    .line 1392
    if-eqz p1, :cond_0

    .line 1393
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1395
    :try_start_1
    invoke-interface {p1}, Lcom/sec/ims/options/ICapabilityServiceEventListener;->onOwnCapabilitiesChanged()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1398
    goto :goto_0

    .line 1396
    :catch_0
    move-exception v1

    .line 1397
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1399
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1401
    :cond_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 1403
    :cond_1
    :goto_1
    return-void
.end method

.method public registerService(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "version"    # Ljava/lang/String;

    .line 3528
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "registerService: called for vzw api layer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3530
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 3531
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "registerService: adding service tuple to list"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3532
    const/4 v0, 0x0

    check-cast v0, [Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTuple(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v0

    .line 3533
    .local v0, "st":Lcom/sec/ims/presence/ServiceTuple;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceTupleList:Ljava/util/List;

    monitor-enter v1

    .line 3534
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mServiceTupleList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3535
    monitor-exit v1

    .line 3536
    .end local v0    # "st":Lcom/sec/ims/presence/ServiceTuple;
    goto :goto_0

    .line 3535
    .restart local v0    # "st":Lcom/sec/ims/presence/ServiceTuple;
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 3537
    .end local v0    # "st":Lcom/sec/ims/presence/ServiceTuple;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    if-ne v0, v1, :cond_1

    .line 3538
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "registerService: calling presence module api"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3539
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    iget v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mDefaultPhoneId:I

    invoke-interface {v0, p1, p2, v1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->registerService(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3542
    :cond_1
    :goto_0
    return-void
.end method

.method public setLegacyLatching(Lcom/sec/ims/util/ImsUri;ZI)Z
    .locals 6
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "isLatching"    # Z
    .param p3, "phoneId"    # I

    .line 2884
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setLegacyLatching: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " isLatching = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2886
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 2887
    .local v0, "capex":Lcom/sec/ims/options/Capabilities;
    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 2888
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getLegacyLatching()Z

    move-result v3

    .line 2889
    .local v3, "oldLatching":Z
    if-eq v3, p2, :cond_1

    .line 2890
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "setLegacyLatching: Latching is changed to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, p3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2891
    invoke-virtual {v0, p2}, Lcom/sec/ims/options/Capabilities;->setLegacyLatching(Z)V

    .line 2892
    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->exponentialCapInfoExpiry:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->setExpCapInfoExpiry(I)V

    .line 2895
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/options/CapabilitiesCache;->persistCachedUri(Lcom/sec/ims/util/ImsUri;)V

    .line 2897
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2898
    .local v1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2899
    invoke-virtual {p0, v1, v0, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyCapabilitiesChanged(Ljava/util/List;Lcom/sec/ims/options/Capabilities;I)V

    .line 2900
    invoke-direct {p0, p2, p3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendRCSLInfoToHQM(ZI)Z

    .line 2901
    const v2, 0x12010002

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2902
    const/4 v2, 0x1

    return v2

    .line 2905
    .end local v1    # "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v3    # "oldLatching":Z
    :cond_1
    return v2
.end method

.method public setOwnCapabilities(IZ)V
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "notifyToRm"    # Z

    .line 2052
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "setOwnCapabilities:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2054
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/options/Capabilities;

    .line 2055
    .local v1, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterServicesWithReg(I)Ljava/util/Set;

    move-result-object v2

    .line 2056
    .local v2, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz v2, :cond_1

    .line 2057
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    .line 2058
    .local v3, "features":J
    invoke-direct {p0, v3, v4, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v3

    .line 2059
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v5

    if-eq p1, v5, :cond_0

    .line 2060
    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterEnrichedCallFeatures(IJ)J

    move-result-wide v3

    goto :goto_0

    .line 2062
    :cond_0
    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithCallState(IJ)J

    move-result-wide v3

    .line 2065
    :goto_0
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setHasVideoOwn(J)V

    .line 2066
    const v5, 0x12010004

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",SETOWN:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2068
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    invoke-virtual {v5, v3, v4, p1}, Lcom/sec/internal/ims/options/OptionsModule;->setOwnCapabilities(JI)V

    .line 2069
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 2070
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v5, v3, v4, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->setOwnCapabilities(JI)V

    .line 2074
    .end local v3    # "features":J
    :cond_1
    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 2075
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v3

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v3

    if-nez v3, :cond_2

    .line 2076
    const-string/jumbo v3, "setOwnCapabilities: Add ownCap to CapabilitiesCache"

    invoke-static {v0, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2078
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v0

    invoke-virtual {v1}, Lcom/sec/ims/options/Capabilities;->clone()Lcom/sec/ims/options/Capabilities;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/options/CapabilitiesCache;->add(Lcom/sec/ims/options/Capabilities;)V
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 2079
    :catch_0
    move-exception v0

    .line 2080
    .local v0, "e":Ljava/lang/CloneNotSupportedException;
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 2081
    .end local v0    # "e":Ljava/lang/CloneNotSupportedException;
    :goto_1
    goto :goto_2

    .line 2083
    :cond_2
    const-string/jumbo v3, "setOwnCapabilities: updateOwnCapabilities"

    invoke-static {v0, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2084
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 2088
    :cond_3
    :goto_2
    if-eqz p2, :cond_4

    .line 2090
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->setOwnCapabilities(ILcom/sec/ims/options/Capabilities;)V

    .line 2093
    :cond_4
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyOwnCapabilitiesChanged(I)V

    .line 2094
    return-void
.end method

.method public setUserActive(Z)V
    .locals 4
    .param p1, "isActive"    # Z

    .line 1902
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IPC successfull user activity"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1903
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1904
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    goto :goto_0

    .line 1906
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    .line 1908
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IPC successfull user activity: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUserLastActive:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1909
    return-void
.end method

.method public start()V
    .locals 2

    .line 520
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "start:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isCheckRcsSwitch()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 523
    :cond_0
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 525
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/ContactCache;->registerListener(Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;)V

    .line 526
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->start()V

    .line 528
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOptionsModule:Lcom/sec/internal/ims/options/OptionsModule;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilityEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/OptionsModule;->registerCapabilityEventListner(Lcom/sec/internal/ims/options/ICapabilityEventListener;)V

    .line 529
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mCapabilityEventListener:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$CapabilityEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->registerCapabilityEventListner(Lcom/sec/internal/ims/options/ICapabilityEventListener;)V

    .line 531
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->registerSimCardEventListener()V

    .line 533
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateMsgAppInfo(Z)V

    .line 534
    return-void
.end method

.method public stop()V
    .locals 2

    .line 891
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 892
    const-string v0, "CapabilityDiscModule"

    const-string/jumbo v1, "stop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 893
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processStop()V

    .line 894
    return-void
.end method

.method public triggerCapexForIncallRegiDeregi(ILcom/sec/ims/ImsRegistration;)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 3876
    const-string/jumbo v0, "options"

    invoke-virtual {p2, v0}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallLists:Ljava/util/Map;

    .line 3877
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 3878
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mActiveCallLists:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 3880
    .local v0, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 3881
    .local v2, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3882
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 3883
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    sget-object v4, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-direct {p0, v3, v4, v5, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)Z

    .line 3885
    .end local v2    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_0
    goto :goto_0

    .line 3887
    .end local v0    # "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    :cond_1
    return-void
.end method

.method public unregisterListener(Lcom/sec/ims/options/ICapabilityServiceEventListener;I)V
    .locals 3
    .param p1, "listener"    # Lcom/sec/ims/options/ICapabilityServiceEventListener;
    .param p2, "phoneId"    # I

    .line 1406
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "unregisterListener: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityDiscModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1407
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 1409
    .local v0, "eventListener":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Lcom/sec/ims/options/ICapabilityServiceEventListener;>;"
    if-eqz v0, :cond_1

    .line 1410
    monitor-enter v0

    .line 1411
    if-eqz p1, :cond_0

    .line 1412
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 1413
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mListenersList:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1415
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 1418
    :cond_1
    :goto_0
    return-void
.end method

.method public updateOwnCapabilities(I)V
    .locals 9
    .param p1, "phoneId"    # I

    .line 1178
    const-wide/16 v0, 0x0

    .line 1179
    .local v0, "features":J
    const-string v2, "CapabilityDiscModule"

    const-string/jumbo v3, "updateOwnCapabilities:"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1180
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAllServiceModules()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/ServiceModuleBase;

    .line 1181
    .local v4, "module":Lcom/sec/internal/ims/ServiceModuleBase;
    if-ne v4, p0, :cond_0

    .line 1182
    goto :goto_0

    .line 1184
    :cond_0
    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->getSupportFeature(I)J

    move-result-wide v5

    or-long/2addr v0, v5

    .line 1185
    .end local v4    # "module":Lcom/sec/internal/ims/ServiceModuleBase;
    goto :goto_0

    .line 1187
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mConfigs:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/CapabilityConfig;->isLastSeenActive()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContext:Landroid/content/Context;

    .line 1188
    const-string v5, "lastseen"

    invoke-static {v3, v5, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v4, :cond_2

    .line 1189
    sget-wide v5, Lcom/sec/ims/options/Capabilities;->FEATURE_LAST_SEEN_ACTIVE:J

    or-long/2addr v0, v5

    .line 1192
    :cond_2
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 1193
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "updateOwnCapabilities: mIsConfiguredOnCapability is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfiguredOnCapability:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1194
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "updateOwnCapabilities: features from all module is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1195
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    iget-boolean v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfiguredOnCapability:Z

    if-eqz v5, :cond_4

    .line 1196
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1197
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v5, :cond_3

    .line 1198
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v5, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v5

    iput v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    .line 1200
    :cond_3
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mImsRegInfoList:Ljava/util/Map;

    .line 1201
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    iget v7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mNetworkType:I

    const/4 v8, 0x0

    invoke-interface {v5, v6, v7, v8, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v5

    .line 1204
    .local v5, "profileServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct {p0, v0, v1, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterFeaturesWithService(JLjava/util/Set;)J

    move-result-wide v0

    .line 1205
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v6

    if-eq p1, v6, :cond_4

    .line 1206
    invoke-direct {p0, p1, v0, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->filterEnrichedCallFeatures(IJ)J

    move-result-wide v0

    .line 1209
    .end local v5    # "profileServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "updateOwnCapabilities: filtered features is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1211
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/options/Capabilities;

    .line 1212
    .local v5, "ownCap":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v5, v0, v1}, Lcom/sec/ims/options/Capabilities;->setFeatures(J)V

    .line 1213
    invoke-virtual {v5, v0, v1}, Lcom/sec/ims/options/Capabilities;->setAvailableFeatures(J)V

    .line 1214
    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mOwnList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1216
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfigured:Z

    .line 1217
    iput-boolean v4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mIsConfiguredOnCapability:Z

    .line 1218
    const-string/jumbo v4, "updateOwnCapabilities: mIsConfiguredOnCapability sets as true."

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1219
    return-void
.end method
