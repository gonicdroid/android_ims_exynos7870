.class public Lcom/sec/internal/ims/presence/PresenceModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "PresenceModule.java"

# interfaces
.implements Lcom/sec/internal/ims/options/ICapabilityExchangeControl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/presence/PresenceModule$Subscription;,
        Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;,
        Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    }
.end annotation


# static fields
.field private static final DEFAULT_DELAY_PUBLISH_TIME:I = 0x5

.field private static final DEFAULT_WAKE_LOCK_TIMEOUT:I = 0x1388

.field private static final EVT_ADD_CONTACT_COMPLETE:I = 0x15

.field private static final EVT_ADD_CONTACT_FOR_CAPEX_COMPLETE:I = 0x16

.field private static final EVT_BAD_EVENT_TIMEOUT:I = 0x1e

.field private static final EVT_BLOCK_COMPLETE:I = 0x18

.field private static final EVT_DELETE_CONTACT_COMPLETE:I = 0x1a

.field private static final EVT_HANDLE_INTENT:I = 0xa

.field private static final EVT_MY_PROFILE_CHANGED:I = 0x1b

.field protected static final EVT_NEW_PRESENCE_INFO:I = 0x11

.field private static final EVT_NEW_PRESENCE_INFO_DELAYED:I = 0x21

.field private static final EVT_NEW_WATCHER_INFO:I = 0x12

.field private static final EVT_PERIODIC_PUBLISH:I = 0x1

.field private static final EVT_PHONEBOOK_UPDATED:I = 0x9

.field protected static final EVT_PUBLISH_COMPLETE:I = 0x10

.field public static final EVT_PUBLISH_REQUEST:I = 0xf

.field private static final EVT_REVOKE_COMPLETE:I = 0x17

.field protected static final EVT_SUBSCRIBE_COMPLETE:I = 0xd

.field private static final EVT_SUBSCRIBE_LIST_COMPLETE:I = 0xb

.field private static final EVT_SUBSCRIBE_LIST_REQUESTED:I = 0x14

.field private static final EVT_SUBSCRIBE_ON_SPECIFIC_LIST_COMPLETE:I = 0xe

.field private static final EVT_SUBSCRIBE_REQUESTED:I = 0x13

.field private static final EVT_SUBSCRIBE_RETRY:I = 0x20

.field private static final EVT_SUBSCRIBE_SPECIFIC_LIST_COMPLETE:I = 0xc

.field private static final EVT_SUBSCRIPTION_TERMINATED:I = 0x25

.field private static final EVT_UNBLOCK_COMPLETE:I = 0x19

.field private static final EVT_UNPUBLISH_REQUEST:I = 0x1c

.field private static final EVT_WAKE_LOCK_TIMEOUT:I = 0x22

.field protected static final INTENT_ACTION_TRIGGER_OMADM_TREE_SYNC:Ljava/lang/String; = "com.samsung.sdm.START_DM_SYNC_SESSION"

.field protected static final INTENT_BAD_EVENT_TIMEOUT:Ljava/lang/String; = "com.sec.internal.ims.presence.bad_event_timeout"

.field protected static final INTENT_EXTRA_KEY_PHONE_ID:Ljava/lang/String; = "KEY_PHONE_ID"

.field protected static final INTENT_EXTRA_KEY_SUBSCRIPTION_ID:Ljava/lang/String; = "KEY_SUBSCRIPTION_ID"

.field protected static final INTENT_PERIODIC_PUBLISH_TIMEOUT:Ljava/lang/String; = "com.sec.internal.ims.presence.publish_timeout"

.field protected static final INTENT_RETRY_PUBLISH:Ljava/lang/String; = "com.sec.internal.ims.presence.retry_publish"

.field protected static final INTENT_RETRY_SUBSCRIBE:Ljava/lang/String; = "com.sec.internal.ims.presence.retry_subscribe"

.field private static final LOG_TAG:Ljava/lang/String; = "PresenceModule"

.field private static final MAX_NUMBER_LIMIT:I = 0x96

.field public static final NAME:Ljava/lang/String;


# instance fields
.field mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

.field mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field protected mCompleteMessages:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sec/ims/util/ImsUri;",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field mContactList:Lcom/sec/internal/ims/options/ContactCache;

.field private final mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

.field mContext:Landroid/content/Context;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field protected mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mLazySubscriptionQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

.field private mModuleHandler:Landroid/os/Handler;

.field private mPendingSubscriptionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/presence/PresenceModule$Subscription;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneCount:I

.field private mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/PhoneIdKeyMap<",
            "Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mPresenceUploadHandler:Landroid/os/Handler;

.field private final mPublishRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

.field private mServiceTupleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/ims/presence/ServiceTuple;",
            ">;"
        }
    .end annotation
.end field

.field protected mSubscribeRetryIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mSubscribeRetryList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/app/PendingIntent;",
            ">;"
        }
    .end annotation
.end field

.field private mSubscriptionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/presence/PresenceModule$Subscription;",
            ">;"
        }
    .end annotation
.end field

.field mTranslation:Lcom/sec/internal/ims/presence/PresenceTranslation;

.field mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field private mUriToSubscribe:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field mWakeLock:Landroid/os/PowerManager$WakeLock;

.field mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 110
    const-class v0, Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/presence/PresenceModule;->NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 10
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 312
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 112
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    .line 116
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 118
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 119
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mTranslation:Lcom/sec/internal/ims/presence/PresenceTranslation;

    .line 121
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    .line 123
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 186
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPhoneCount:I

    .line 187
    new-instance v2, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v2}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPublishRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 224
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    .line 227
    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mLazySubscriptionQueue:Ljava/util/Queue;

    .line 228
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    .line 229
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPendingSubscriptionList:Ljava/util/List;

    .line 230
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryList:Ljava/util/Map;

    .line 233
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mServiceTupleList:Ljava/util/List;

    .line 256
    new-instance v2, Lcom/sec/internal/ims/util/SimpleEventLog;

    sget-object v3, Lcom/sec/internal/ims/presence/PresenceModule;->NAME:Ljava/lang/String;

    const/16 v4, 0x14

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 258
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceUploadHandler:Landroid/os/Handler;

    .line 259
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mModuleHandler:Landroid/os/Handler;

    .line 261
    new-instance v2, Lcom/sec/internal/ims/presence/PresenceModule$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/presence/PresenceModule$1;-><init>(Lcom/sec/internal/ims/presence/PresenceModule;)V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 286
    new-instance v2, Lcom/sec/internal/ims/presence/PresenceModule$2;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/presence/PresenceModule$2;-><init>(Lcom/sec/internal/ims/presence/PresenceModule;)V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 301
    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    .line 302
    new-instance v2, Lcom/sec/internal/ims/presence/PresenceModule$3;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/presence/PresenceModule$3;-><init>(Lcom/sec/internal/ims/presence/PresenceModule;)V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    .line 1236
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCompleteMessages:Ljava/util/Map;

    .line 314
    iput-object p2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    .line 316
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v2

    .line 318
    .local v2, "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    iput v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPhoneCount:I

    .line 320
    new-instance v3, Lcom/sec/internal/ims/presence/PresenceTranslation;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/presence/PresenceTranslation;-><init>(Lcom/sec/internal/ims/presence/PresenceModule;)V

    iput-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mTranslation:Lcom/sec/internal/ims/presence/PresenceTranslation;

    .line 321
    new-instance v3, Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPhoneCount:I

    new-instance v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    invoke-direct {v5, v0}, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;-><init>(Lcom/sec/internal/ims/presence/PresenceModule$1;)V

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;-><init>(ILjava/lang/Object;)V

    iput-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 323
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 324
    .local v3, "filter":Landroid/content/IntentFilter;
    const-string v4, "com.sec.internal.ims.presence.publish_timeout"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 325
    const-string v4, "com.sec.internal.ims.presence.bad_event_timeout"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 326
    const-string v4, "com.sec.internal.ims.presence.retry_publish"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 328
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 329
    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    .line 330
    .local v4, "subRetryFilter":Landroid/content/IntentFilter;
    const-string v5, "com.sec.internal.ims.presence.retry_subscribe"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 334
    const-string/jumbo v5, "urn"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 335
    const/4 v5, 0x1

    const-string/jumbo v6, "subscriptionid"

    invoke-virtual {v4, v6, v5}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 336
    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v6, v7, v4, v0, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 338
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    iget v7, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPhoneCount:I

    if-ge v6, v7, :cond_0

    .line 339
    new-instance v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    invoke-direct {v7, v0}, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;-><init>(Lcom/sec/internal/ims/presence/PresenceModule$1;)V

    .line 340
    .local v7, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v8

    iput-object v8, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSimCardManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 341
    new-instance v8, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {v8, v6}, Lcom/sec/ims/presence/PresenceInfo;-><init>(I)V

    iput-object v8, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    .line 342
    new-instance v8, Lcom/sec/internal/ims/presence/SocialPresenceCache;

    iget-object v9, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    invoke-direct {v8, v9, v6}, Lcom/sec/internal/ims/presence/SocialPresenceCache;-><init>(Landroid/content/Context;I)V

    iput-object v8, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    .line 343
    iget-object v8, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v6, v7}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->put(ILjava/lang/Object;)V

    .line 338
    .end local v7    # "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 346
    .end local v6    # "i":I
    :cond_0
    const-string/jumbo v0, "power"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 347
    .local v0, "pm":Landroid/os/PowerManager;
    const-string v6, "PresenceModule"

    if-eqz v0, :cond_1

    .line 348
    invoke-virtual {v0, v5, v6}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v5

    iput-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 349
    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v5, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 352
    :cond_1
    const-string v1, "created"

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/presence/PresenceModule;Ljava/lang/String;I)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/presence/PresenceModule;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # I

    .line 107
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->getSubscription(Ljava/lang/String;I)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/presence/PresenceModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/presence/PresenceModule;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/presence/PresenceModule;
    .param p1, "x1"    # I

    .line 107
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->updateFeatures(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/presence/PresenceModule;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/presence/PresenceModule;

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceUploadHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/presence/PresenceModule;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/presence/PresenceModule;
    .param p1, "x1"    # I

    .line 107
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->checkAndClearPresencePreferences(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/presence/PresenceModule;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/presence/PresenceModule;
    .param p1, "x1"    # I

    .line 107
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->resetPublishErrorHandling(I)V

    return-void
.end method

.method private acquireWakeLock()V
    .locals 4

    .line 2037
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    .line 2038
    return-void

    .line 2041
    :cond_0
    monitor-enter v0

    .line 2042
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 2044
    const/16 v1, 0x22

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(I)V

    .line 2045
    const-wide/16 v2, 0x1388

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->sendEmptyMessageDelayed(IJ)Z

    .line 2046
    monitor-exit v0

    .line 2047
    return-void

    .line 2046
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private buildPresenceInfoForThirdParty(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 3146
    const-string v0, "PresenceModule"

    const-string v1, "buildPresenceInfoForThirdParty"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3148
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mServiceTupleList:Ljava/util/List;

    monitor-enter v0

    .line 3149
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mServiceTupleList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3150
    monitor-exit v0

    return-void

    .line 3153
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mServiceTupleList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/presence/ServiceTuple;

    .line 3154
    .local v2, "st":Lcom/sec/ims/presence/ServiceTuple;
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v3, v2}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 3155
    .end local v2    # "st":Lcom/sec/ims/presence/ServiceTuple;
    goto :goto_0

    .line 3156
    :cond_1
    monitor-exit v0

    .line 3157
    return-void

    .line 3156
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private checkAndClearPresencePreferences(I)V
    .locals 8
    .param p1, "phoneId"    # I

    .line 505
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 507
    .local v0, "pref":Landroid/content/SharedPreferences;
    const-string v1, "imsi"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 508
    .local v2, "imsi":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSimCardManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 510
    .local v3, "phoneIdImsi":Ljava/lang/String;
    if-eqz v2, :cond_0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 511
    const-string v1, "PresenceModule"

    const-string v4, "Imsi Match Nothing to do return"

    invoke-static {v1, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 512
    return-void

    .line 515
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 516
    .local v4, "editor":Landroid/content/SharedPreferences$Editor;
    const-string/jumbo v5, "publish_etag"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 517
    const-wide/16 v5, 0x0

    const-string/jumbo v7, "publish_expire_timer"

    invoke-interface {v4, v7, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 518
    invoke-interface {v4, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 519
    const-string/jumbo v1, "publish_timeout"

    invoke-interface {v4, v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 520
    const-string v1, "BadEventTimestamp"

    invoke-interface {v4, v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 523
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 524
    return-void
.end method

.method private checkIfValidEtag(I)Z
    .locals 14
    .param p1, "phoneId"    # I

    .line 2520
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2523
    .local v0, "pref":Landroid/content/SharedPreferences;
    const-string v1, "imsi"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2524
    .local v1, "imsi":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSimCardManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 2525
    .local v3, "newImsi":Ljava/lang/String;
    const-wide/16 v4, 0x0

    const-string/jumbo v6, "publish_expire_timer"

    invoke-interface {v0, v6, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 2526
    .local v6, "expireTimer":J
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->loadPublishTimestamp(I)J

    move-result-wide v8

    .line 2528
    .local v8, "publishTimer":J
    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v10, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v10

    if-eqz v10, :cond_0

    .line 2529
    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v10, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    cmp-long v10, v10, v4

    if-lez v10, :cond_1

    .line 2530
    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v8, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    .line 2531
    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-wide v4, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    goto :goto_0

    .line 2533
    :cond_0
    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v10, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v11, :cond_1

    .line 2534
    cmp-long v10, v8, v4

    if-nez v10, :cond_1

    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v10, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    cmp-long v10, v10, v4

    if-lez v10, :cond_1

    .line 2535
    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v8, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    .line 2536
    iget-object v10, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-wide v4, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    .line 2540
    :cond_1
    :goto_0
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    .line 2541
    .local v4, "currentTime":Ljava/util/Date;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "checkIfValidEtag currentTime.getTime()="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " publishTimer="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " expireTimer="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, " currentTime-publishTimer="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2543
    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    sub-long/2addr v10, v8

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2541
    const-string v10, "PresenceModule"

    invoke-static {v10, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2545
    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    sub-long/2addr v10, v8

    div-long/2addr v10, v12

    cmp-long v5, v10, v6

    if-gez v5, :cond_2

    .line 2546
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 2547
    const/4 v2, 0x1

    return v2

    .line 2549
    :cond_2
    return v2
.end method

.method private checkModuleReady(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 2814
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "PresenceModule"

    if-nez v0, :cond_0

    .line 2815
    const-string v0, "checkModuleReady: module not running"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2816
    return v1

    .line 2819
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2820
    const-string v0, "checkModuleReady: not ready to request"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2821
    return v1

    .line 2824
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-nez v0, :cond_2

    .line 2825
    const-string v0, "checkModuleReady: mnoStrategy is null."

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2826
    return v1

    .line 2829
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-nez v0, :cond_3

    .line 2830
    const-string v0, "checkModuleReady: mUriGenerator is null"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2831
    return v1

    .line 2834
    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method private cleanExpiredSubscription()V
    .locals 4

    .line 2768
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2770
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/presence/PresenceModule$Subscription;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2771
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 2773
    .local v1, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isSingleFetch()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getState()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 2774
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cleanExpiredSubscription(): expired uri "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2776
    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getUriList()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2774
    const-string v3, "PresenceModule"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2778
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 2780
    .end local v1    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_0
    goto :goto_0

    .line 2781
    :cond_1
    return-void
.end method

.method private clearWakeLock()Z
    .locals 3

    .line 2050
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2051
    return v1

    .line 2054
    :cond_0
    monitor-enter v0

    .line 2055
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2056
    monitor-exit v0

    return v1

    .line 2058
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2059
    const/16 v1, 0x22

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(I)V

    .line 2060
    const/4 v1, 0x1

    monitor-exit v0

    return v1

    .line 2061
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private convertUriType(Lcom/sec/ims/util/ImsUri;ZI)Lcom/sec/ims/util/ImsUri;
    .locals 5
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "useSipOnly"    # Z
    .param p3, "phoneId"    # I

    .line 2838
    invoke-virtual {p0, p1, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->getPresenceInfo(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v0

    .line 2841
    .local v0, "info":Lcom/sec/ims/presence/PresenceInfo;
    if-nez v0, :cond_0

    .line 2842
    move-object v1, p1

    .local v1, "uriToReqeust":Lcom/sec/ims/util/ImsUri;
    goto :goto_1

    .line 2844
    .end local v1    # "uriToReqeust":Lcom/sec/ims/util/ImsUri;
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2845
    invoke-virtual {v0}, Lcom/sec/ims/presence/PresenceInfo;->getTelUri()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/sec/ims/presence/PresenceInfo;->getTelUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p1

    .restart local v1    # "uriToReqeust":Lcom/sec/ims/util/ImsUri;
    :goto_0
    goto :goto_1

    .line 2847
    .end local v1    # "uriToReqeust":Lcom/sec/ims/util/ImsUri;
    :cond_2
    invoke-virtual {v0}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    goto :goto_1

    :cond_3
    move-object v1, p1

    .line 2851
    .restart local v1    # "uriToReqeust":Lcom/sec/ims/util/ImsUri;
    :goto_1
    const-string v2, "PresenceModule"

    if-eqz p2, :cond_4

    .line 2852
    const-string v3, "convertUriType: SIP uritype is enforced"

    invoke-static {v2, p3, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2853
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 2856
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "convertUriType: requested uri = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p3, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2858
    return-object v1
.end method

.method private getPollListSubExp(I)I
    .locals 3
    .param p1, "phoneId"    # I

    .line 1062
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1063
    const/16 v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1062
    const-string v2, "omadm/./3GPP_IMS/POLL_LIST_SUB_EXP"

    invoke-static {v0, v2, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private getPublishETag(I)Ljava/lang/String;
    .locals 3
    .param p1, "phoneId"    # I

    .line 2554
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2557
    .local v0, "pref":Landroid/content/SharedPreferences;
    const-string/jumbo v1, "publish_etag"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getSubscription(Lcom/sec/ims/util/ImsUri;ZI)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .locals 4
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "isSingleFetch"    # Z
    .param p3, "phoneId"    # I

    .line 2719
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 2720
    const-string v1, "PresenceModule"

    const-string v2, "getSubscription: uri is null"

    invoke-static {v1, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2721
    return-object v0

    .line 2724
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 2726
    .local v2, "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isSingleFetch()Z

    move-result v3

    if-ne v3, p2, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v3

    if-ne v3, p3, :cond_1

    if-nez p2, :cond_2

    .line 2727
    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isExpired()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2728
    goto :goto_0

    .line 2731
    :cond_2
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->contains(Lcom/sec/ims/util/ImsUri;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2732
    return-object v2

    .line 2734
    .end local v2    # "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_3
    goto :goto_0

    .line 2735
    :cond_4
    return-object v0
.end method

.method private getSubscription(Ljava/lang/String;I)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .locals 4
    .param p1, "subscriptionId"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 2739
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 2740
    const-string v1, "PresenceModule"

    const-string v2, "getSubscription: subscriptionId is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2741
    return-object v0

    .line 2744
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 2745
    .local v2, "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getSubscriptionId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v3

    if-ne v3, p2, :cond_1

    .line 2746
    return-object v2

    .line 2748
    .end local v2    # "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_1
    goto :goto_0

    .line 2749
    :cond_2
    return-object v0
.end method

.method private handleExpBackOffRetry(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)V
    .locals 9
    .param p1, "subscription"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 2216
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v0

    .line 2217
    .local v0, "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleExpBackOffRetry: EXP_BACKOFF_RETRY count = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2218
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRetryCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2217
    const-string v2, "PresenceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2220
    const-wide/16 v3, 0x0

    .line 2225
    .local v3, "expBackoffRetryTimer":J
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    move-result-object v1

    sget-object v5, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ne v1, v5, :cond_1

    .line 2226
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRetryCount()I

    move-result v1

    if-ne v1, v7, :cond_0

    .line 2227
    const-string v1, "handleExpBackOffRetry: notifying polling failure"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2228
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    invoke-interface {v1, v8, v0}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onPollingRequested(ZI)V

    .line 2230
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v1

    new-array v2, v6, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v5, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v5, v2, v8

    sget-object v5, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v5, v2, v7

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2231
    nop

    .line 2232
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRetryCount()I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->calListSubscribeExponentialBackOffRetryTime(II)J

    move-result-wide v3

    goto :goto_0

    .line 2234
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_CONTACT_CHANGE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v1, v2, :cond_2

    .line 2235
    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v1

    new-array v2, v6, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v5, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v5, v2, v8

    sget-object v5, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v5, v2, v7

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2236
    nop

    .line 2237
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRetryCount()I

    move-result v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->calSubscribeExponentialBackOffRetryTime(II)J

    move-result-wide v3

    .line 2240
    :cond_2
    :goto_0
    const-wide/16 v1, 0x0

    cmp-long v1, v3, v1

    if-eqz v1, :cond_3

    .line 2241
    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2242
    const-wide/16 v1, 0x3e8

    mul-long/2addr v1, v3

    .line 2243
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getSubscriptionId()Ljava/lang/String;

    move-result-object v5

    .line 2242
    invoke-direct {p0, v1, v2, v5, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->startSubscribeRetryTimer(JLjava/lang/String;I)V

    goto :goto_1

    .line 2245
    :cond_3
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2247
    :goto_1
    return-void
.end method

.method private hasSubscription(Lcom/sec/ims/util/ImsUri;)Z
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 2754
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 2756
    .local v1, "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isExpired()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2757
    goto :goto_0

    .line 2760
    :cond_0
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->contains(Lcom/sec/ims/util/ImsUri;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2761
    const/4 v0, 0x1

    return v0

    .line 2763
    .end local v1    # "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_1
    goto :goto_0

    .line 2764
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private isRegProhibited(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 3290
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_0

    .line 3291
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 3292
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationList()Ljava/util/Map;

    move-result-object v1

    .line 3293
    .local v1, "mRegistrationList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/ims/ImsRegistration;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 3294
    .local v2, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/ImsRegistration;

    .line 3295
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v3, :cond_0

    .line 3296
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->isProhibited()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/ims/ImsRegistration;->setProhibited(Z)V

    .line 3297
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isRegProhibited: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->isProhibited()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "PresenceModule"

    invoke-static {v5, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3298
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->isProhibited()Z

    move-result v4

    return v4

    .line 3301
    .end local v0    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v1    # "mRegistrationList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/ims/ImsRegistration;>;"
    .end local v2    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private loadBadEventTimestamp(I)J
    .locals 8
    .param p1, "phoneId"    # I

    .line 3201
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3203
    .local v0, "pref":Landroid/content/SharedPreferences;
    const-wide/16 v1, 0x0

    const-string v3, "BadEventTimestamp"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 3204
    .local v3, "lastBadEventTimestamp":J
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    .line 3205
    .local v5, "current":Ljava/util/Date;
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    cmp-long v6, v3, v6

    if-lez v6, :cond_0

    .line 3206
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "loadBadEventTimestamp: abnormal case, clear lastBadEventTimestamp "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " to 0"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PresenceModule"

    invoke-static {v7, p1, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3208
    invoke-direct {p0, v1, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->saveBadEventTimestamp(JI)V

    .line 3209
    return-wide v1

    .line 3211
    :cond_0
    return-wide v3
.end method

.method private loadPresenceStorage(Ljava/util/List;I)V
    .locals 5
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;I)V"
        }
    .end annotation

    .line 3215
    .local p1, "teluris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->get(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    .line 3216
    .local v0, "piMap":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/PresenceInfo;>;"
    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 3217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadPresenceStorage: found "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " presenceInfo from DB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceModule"

    invoke-static {v2, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3218
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 3219
    .local v2, "teluri":Lcom/sec/ims/util/ImsUri;
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/presence/PresenceInfo;

    .line 3220
    .local v3, "pi":Lcom/sec/ims/presence/PresenceInfo;
    if-nez v3, :cond_0

    .line 3222
    new-instance v4, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {v4, p2}, Lcom/sec/ims/presence/PresenceInfo;-><init>(I)V

    move-object v3, v4

    .line 3223
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/ims/presence/PresenceInfo;->setTelUri(Ljava/lang/String;)V

    .line 3225
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->add(Lcom/sec/ims/presence/PresenceInfo;)V

    .line 3226
    .end local v2    # "teluri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "pi":Lcom/sec/ims/presence/PresenceInfo;
    goto :goto_0

    :cond_1
    goto :goto_2

    .line 3228
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 3230
    .restart local v2    # "teluri":Lcom/sec/ims/util/ImsUri;
    new-instance v3, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {v3, p2}, Lcom/sec/ims/presence/PresenceInfo;-><init>(I)V

    .line 3231
    .restart local v3    # "pi":Lcom/sec/ims/presence/PresenceInfo;
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/ims/presence/PresenceInfo;->setTelUri(Ljava/lang/String;)V

    .line 3232
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->add(Lcom/sec/ims/presence/PresenceInfo;)V

    .line 3233
    .end local v2    # "teluri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "pi":Lcom/sec/ims/presence/PresenceInfo;
    goto :goto_1

    .line 3235
    :cond_3
    :goto_2
    return-void
.end method

.method private loadPublishTimestamp(I)J
    .locals 8
    .param p1, "phoneId"    # I

    .line 2480
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2483
    .local v0, "pref":Landroid/content/SharedPreferences;
    const-wide/16 v1, 0x0

    const-string/jumbo v3, "publish_timeout"

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 2484
    .local v3, "lastPublishTimestamp":J
    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    .line 2485
    .local v5, "current":Ljava/util/Date;
    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    cmp-long v6, v3, v6

    if-lez v6, :cond_0

    .line 2486
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "loadPublishTimestamp: abnormal case, clear lastPublishTimestamp "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " to 0"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PresenceModule"

    invoke-static {v7, p1, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2488
    invoke-direct {p0, v1, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->savePublishTimestamp(JI)V

    .line 2489
    return-wide v1

    .line 2492
    :cond_0
    return-wide v3
.end method

.method private loadRandomTupleId(JI)Ljava/lang/String;
    .locals 3
    .param p1, "feature"    # J
    .param p3, "phoneId"    # I

    .line 665
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 667
    .local v0, "pref":Landroid/content/SharedPreferences;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tupleId_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 668
    .local v1, "key":Ljava/lang/String;
    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 670
    .local v2, "retTupleId":Ljava/lang/String;
    return-object v2
.end method

.method private onBadEventTimeout(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1935
    const-string v0, "PresenceModule"

    const-string v1, "onBadEventTimeout: "

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1937
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 1938
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->stopBadEventTimer(I)V

    .line 1939
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 1940
    const/16 v0, 0xf

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 1942
    :cond_0
    return-void
.end method

.method private onMyProfileChanged(Lcom/sec/ims/presence/PresenceInfo;I)V
    .locals 4
    .param p1, "info"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p2, "phoneId"    # I

    .line 2270
    const-string v0, "PresenceModule"

    const-string v1, "onMyProfileChanged:"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2272
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    .line 2274
    .local v1, "ownInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setDisplayName(Ljava/lang/String;)V

    .line 2275
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getEmail()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setEmail(Ljava/lang/String;)V

    .line 2276
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getPhoneNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setPhoneNumber(Ljava/lang/String;)V

    .line 2277
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getCyworld()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setCyworld(Ljava/lang/String;)V

    .line 2278
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getTwitter()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setTwitter(Ljava/lang/String;)V

    .line 2279
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getFacebook()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setFacebook(Ljava/lang/String;)V

    .line 2280
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getHomepage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setHomepage(Ljava/lang/String;)V

    .line 2281
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getBirthday()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setBirthday(Ljava/lang/String;)V

    .line 2282
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getTimestamp()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/sec/ims/presence/PresenceInfo;->setTimestamp(J)V

    .line 2284
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, p2, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2286
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mHasSocialPresenceSupport:Z

    if-eqz v0, :cond_0

    .line 2287
    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->publish(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2289
    :cond_0
    return-void
.end method

.method private onNewPresenceInformation(Lcom/sec/ims/presence/PresenceInfo;I)V
    .locals 19
    .param p1, "info"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p2, "phoneId"    # I

    .line 1405
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v15, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNewPresenceInformation: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v15, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1407
    invoke-direct {v6, v15}, Lcom/sec/internal/ims/presence/PresenceModule;->checkModuleReady(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1408
    return-void

    .line 1411
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1412
    .local v0, "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1414
    .local v2, "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getTelUri()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v3

    :goto_0
    move-object/from16 v16, v3

    .line 1416
    .local v16, "uri":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getSubscriptionId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3, v15}, Lcom/sec/internal/ims/presence/PresenceModule;->getSubscription(Ljava/lang/String;I)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v14

    .line 1417
    .local v14, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    if-nez v14, :cond_2

    .line 1418
    const-string v3, "onNewPresenceInformation: failed to fetch subscription"

    invoke-static {v1, v15, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1419
    return-void

    .line 1423
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getServiceList()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/ims/presence/ServiceTuple;->getFeatures(Ljava/util/List;)J

    move-result-wide v3

    sget-wide v8, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    invoke-static {v3, v4, v8, v9}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1424
    invoke-virtual {v14}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getUriList()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 1425
    .local v3, "sUri":Lcom/sec/ims/util/ImsUri;
    invoke-static {}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->getInstance()Lcom/sec/internal/ims/options/BotServiceIdTranslator;

    move-result-object v4

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v5, v8}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->register(Ljava/lang/String;Ljava/lang/String;)V

    .line 1426
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lcom/sec/ims/presence/PresenceInfo;->setUri(Ljava/lang/String;)V

    .line 1427
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Lcom/sec/ims/presence/PresenceInfo;->setTelUri(Ljava/lang/String;)V

    .line 1430
    .end local v3    # "sUri":Lcom/sec/ims/util/ImsUri;
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->isFetchSuccess()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_5

    .line 1431
    iget-object v3, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getTelUri()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1432
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    .line 1438
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v6, v3, v15}, Lcom/sec/internal/ims/presence/PresenceModule;->getPresenceInfo(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v3

    .line 1439
    .local v3, "cachedInfo":Lcom/sec/ims/presence/PresenceInfo;
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 1440
    invoke-virtual {v3}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Lcom/sec/ims/presence/PresenceInfo;->setUri(Ljava/lang/String;)V

    .line 1443
    .end local v3    # "cachedInfo":Lcom/sec/ims/presence/PresenceInfo;
    :cond_4
    invoke-static/range {v16 .. v16}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 1444
    invoke-static/range {v16 .. v16}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1447
    :cond_5
    if-eqz v16, :cond_7

    invoke-static/range {v16 .. v16}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 1448
    invoke-static/range {v16 .. v16}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1449
    iget-object v3, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1456
    :cond_6
    :goto_1
    move-object v12, v0

    move-object v13, v2

    goto :goto_2

    .line 1451
    :cond_7
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v14}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getUriList()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v3

    .line 1452
    move-object v2, v0

    move-object v12, v0

    move-object v13, v2

    .line 1456
    .end local v0    # "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v2    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v12, "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v13, "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :goto_2
    invoke-virtual {v14}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isSingleFetch()Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v14}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_9

    .line 1457
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 1458
    .local v2, "telUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v14, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->containsDropUri(Lcom/sec/ims/util/ImsUri;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1459
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onNewPresenceInformation: remove this in DropUris : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v15, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1460
    invoke-virtual {v14, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->removeDropUri(Lcom/sec/ims/util/ImsUri;)V

    .line 1462
    .end local v2    # "telUri":Lcom/sec/ims/util/ImsUri;
    :cond_8
    goto :goto_3

    .line 1466
    :cond_9
    invoke-virtual {v14}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_LAZY:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v0, v2, :cond_b

    .line 1467
    iget-object v0, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mLazySubscriptionQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mLazySubscriptionQueue:Ljava/util/Queue;

    .line 1468
    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mLazySubscriptionQueue:Ljava/util/Queue;

    .line 1469
    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/util/ImsUri;

    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 1470
    invoke-virtual {v14}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isLongLivedSubscription()Z

    move-result v0

    if-nez v0, :cond_a

    .line 1471
    const-string v0, "onNewPresenceInformation: lazy subscription not in order"

    invoke-static {v1, v15, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNewPresenceInformation: delayed uri "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v15, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1473
    const/16 v0, 0x21

    invoke-virtual {v6, v0, v15, v4, v7}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v6, v0, v1, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1474
    return-void

    .line 1476
    :cond_a
    iget-object v0, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mLazySubscriptionQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 1477
    iget-object v0, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mLazySubscriptionQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    .line 1481
    :cond_b
    invoke-direct {v6, v12, v7, v15}, Lcom/sec/internal/ims/presence/PresenceModule;->updatePresenceDatabase(Ljava/util/List;Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 1483
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getServiceList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/presence/ServiceTuple;->getFeatures(Ljava/util/List;)J

    move-result-wide v17

    .line 1484
    .local v17, "features":J
    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    iget-object v0, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1485
    invoke-virtual {v14}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v5, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 1484
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v3, v17

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/presence/PresenceModule;->translateToCapExResult(Lcom/sec/ims/presence/PresenceInfo;Lcom/sec/ims/util/ImsUri;JLcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;)Lcom/sec/internal/ims/options/CapExResult;

    move-result-object v0

    .line 1486
    .local v0, "result":Lcom/sec/internal/ims/options/CapExResult;
    iget-object v8, v6, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v8, :cond_c

    .line 1487
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getPidf()Ljava/lang/String;

    move-result-object v1

    move-object v9, v13

    move-wide/from16 v10, v17

    move-object v2, v12

    .end local v12    # "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v2, "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object v12, v0

    move-object v3, v13

    .end local v13    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v3, "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object v13, v1

    move-object v1, v14

    .end local v14    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .local v1, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    move/from16 v14, p2

    invoke-interface/range {v8 .. v14}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onCapabilityUpdate(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;I)V

    goto :goto_4

    .line 1486
    .end local v1    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .end local v2    # "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v3    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v12    # "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v13    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v14    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_c
    move-object v2, v12

    move-object v3, v13

    move-object v1, v14

    .line 1489
    .end local v12    # "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v13    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v14    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .restart local v1    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .restart local v2    # "uriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v3    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :goto_4
    return-void
.end method

.method private onNewWatcherInformation(Lcom/sec/ims/presence/PresenceInfo;I)V
    .locals 12
    .param p1, "info"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p2, "phoneId"    # I

    .line 1492
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNewWatcherInformation: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1494
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-nez v0, :cond_0

    .line 1495
    const-string v0, "onNewWatcherInformation: mUriGenerator is null"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1496
    return-void

    .line 1499
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getState()I

    move-result v0

    sget-object v2, Lcom/sec/ims/presence/Constants$PresenceUserState;->PENDING:Lcom/sec/ims/presence/Constants$PresenceUserState;

    invoke-virtual {v2}, Lcom/sec/ims/presence/Constants$PresenceUserState;->toInteger()I

    move-result v2

    if-ne v0, v2, :cond_1

    .line 1501
    const-string/jumbo v0, "response to watcher info pending subscribe is not implemented."

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1504
    :cond_1
    const/4 v0, 0x0

    .line 1505
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->isFetchSuccess()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1506
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v0, v1

    .line 1507
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1509
    :cond_2
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getSubscriptionId()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->getSubscription(Ljava/lang/String;I)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v1

    .line 1510
    .local v1, "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    if-eqz v1, :cond_3

    .line 1511
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getUriList()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v2

    .line 1514
    .end local v1    # "sub":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_3
    :goto_0
    if-eqz v0, :cond_4

    .line 1515
    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->updatePresenceDatabase(Ljava/util/List;Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 1517
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1518
    .local v1, "telUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getServiceList()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/presence/ServiceTuple;->getFeatures(Ljava/util/List;)J

    move-result-wide v9

    .line 1519
    .local v9, "features":J
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1520
    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v8, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 1519
    move-object v3, p0

    move-object v4, p1

    move-object v5, v1

    move-wide v6, v9

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/presence/PresenceModule;->translateToCapExResult(Lcom/sec/ims/presence/PresenceInfo;Lcom/sec/ims/util/ImsUri;JLcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;)Lcom/sec/internal/ims/options/CapExResult;

    move-result-object v11

    .line 1522
    .local v11, "result":Lcom/sec/internal/ims/options/CapExResult;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v2, :cond_4

    .line 1523
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getPidf()Ljava/lang/String;

    move-result-object v7

    move-object v3, v0

    move-wide v4, v9

    move-object v6, v11

    move v8, p2

    invoke-interface/range {v2 .. v8}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onCapabilityUpdate(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;I)V

    .line 1527
    .end local v1    # "telUri":Lcom/sec/ims/util/ImsUri;
    .end local v9    # "features":J
    .end local v11    # "result":Lcom/sec/internal/ims/options/CapExResult;
    :cond_4
    return-void
.end method

.method private onPeriodicPublish(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 2029
    const-string v0, "PresenceModule"

    const-string v1, "onPeriodicPublish:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2031
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->publish(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2033
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->startPublishTimer(I)V

    .line 2034
    return-void
.end method

.method private onPublishComplete(Lcom/sec/internal/ims/presence/PresenceResponse;I)V
    .locals 9
    .param p1, "response"    # Lcom/sec/internal/ims/presence/PresenceResponse;
    .param p2, "phoneId"    # I

    .line 1536
    const-string v0, "PresenceModule"

    if-nez p1, :cond_0

    .line 1537
    const-string v1, "onPublishComplete: response is null"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1538
    return-void

    .line 1540
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPublishComplete: success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1541
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Publish - completed, response = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 1542
    const v1, 0x12090003

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1544
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 1546
    .local v1, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->clearWakeLock()Z

    .line 1548
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_9

    .line 1549
    const/4 v2, 0x0

    .line 1550
    .local v2, "isRefreshPublish":Z
    iput-boolean v3, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    .line 1551
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->stopBadEventTimer(I)V

    .line 1552
    const/4 v4, 0x0

    invoke-virtual {p0, v4, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 1553
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->resetPublishErrorHandling(I)V

    .line 1557
    instance-of v5, p1, Lcom/sec/internal/ims/presence/PublishPresenceResponse;

    if-eqz v5, :cond_1

    .line 1558
    move-object v5, p1

    check-cast v5, Lcom/sec/internal/ims/presence/PublishPresenceResponse;

    .line 1559
    .local v5, "publishResponse":Lcom/sec/internal/ims/presence/PublishPresenceResponse;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getEtag:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1560
    invoke-virtual {v5}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getEtag()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " getExpireseTimer:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1562
    invoke-virtual {v5}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getExpiresTimer()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1559
    invoke-static {v0, p2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1565
    invoke-virtual {v5}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getEtag()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getExpiresTimer()J

    move-result-wide v7

    invoke-direct {p0, v6, v7, v8, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->savePublishETag(Ljava/lang/String;JI)V

    .line 1566
    invoke-virtual {v5}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->isRefresh()Z

    move-result v2

    .line 1567
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-direct {p0, v6, v7, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->savePublishTimestamp(JI)V

    .line 1568
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onPublishComplete(), isRefresh : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, p2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1571
    .end local v5    # "publishResponse":Lcom/sec/internal/ims/presence/PublishPresenceResponse;
    :cond_1
    iput v4, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNotProvisionedCount:I

    .line 1572
    iput v4, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishExpBackOffRetryCount:I

    .line 1573
    iput v4, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishRequestTimeout:I

    .line 1574
    iput v4, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNoResponseCount:I

    .line 1579
    iget-object v5, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_2

    .line 1580
    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPublishRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1582
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_PROVISIONING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v5, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 1585
    :cond_2
    invoke-static {p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4, p2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needUnpublish(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1586
    const/16 v4, 0x1c

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 1595
    :cond_3
    if-nez v2, :cond_4

    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v4, :cond_4

    .line 1596
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v5

    invoke-interface {v4, v5, v3, p2}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onMediaReady(ZZI)V

    .line 1598
    :cond_4
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPendingSubscriptionList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    .line 1599
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPendingSubscriptionList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 1600
    .local v4, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/presence/PresenceModule$Subscription;>;"
    const-string v5, "onPublishComplete, pending subscription"

    invoke-static {v0, p2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1601
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1602
    const-string v5, "onPublishComplete, process subscription retry for pending list"

    invoke-static {v0, p2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1604
    const/16 v5, 0x20

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 1606
    :cond_5
    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPendingSubscriptionList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 1609
    .end local v4    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/presence/PresenceModule$Subscription;>;"
    :cond_6
    :goto_1
    iget-object v4, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRcsProfile:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object v4, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_8

    .line 1611
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onPublishComplete,start PublishTimer: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, p2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1612
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->startPublishTimer(I)V

    .line 1614
    .end local v2    # "isRefreshPublish":Z
    :cond_8
    goto :goto_2

    .line 1615
    :cond_9
    instance-of v0, p1, Lcom/sec/internal/ims/presence/PublishPresenceResponse;

    if-eqz v0, :cond_a

    .line 1616
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/presence/PublishPresenceResponse;

    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->onPublishFailed(Lcom/sec/internal/ims/presence/PublishPresenceResponse;I)V

    .line 1619
    :cond_a
    :goto_2
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v0, :cond_b

    .line 1620
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->onEABPublishComplete(Lcom/sec/internal/ims/presence/PresenceResponse;)V

    .line 1623
    :cond_b
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1624
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 1625
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "RCPC"

    invoke-virtual {v0, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_3

    .line 1627
    :cond_c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "RCPF"

    invoke-virtual {v0, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1629
    :goto_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "overwrite_mode"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1630
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const-string v3, "DRCS"

    invoke-static {p2, v2, v3, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 1631
    return-void
.end method

.method private onPublishFailed(Lcom/sec/internal/ims/presence/PublishPresenceResponse;I)V
    .locals 20
    .param p1, "response"    # Lcom/sec/internal/ims/presence/PublishPresenceResponse;
    .param p2, "phoneId"    # I

    .line 1634
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    .line 1635
    .local v2, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    iget-object v3, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 1636
    .local v3, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    .line 1637
    const-string v5, "PresenceModule"

    if-nez v2, :cond_0

    .line 1638
    const-string v4, "onPublishFailed: mnoStrategy is null."

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1639
    return-void

    .line 1642
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getReason()Lcom/sec/internal/ims/presence/PresenceFailureReason;

    move-result-object v6

    .line 1643
    .local v6, "errorReason":Lcom/sec/internal/ims/presence/PresenceFailureReason;
    nop

    .line 1644
    const/4 v7, 0x1

    invoke-interface {v2, v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    move-result-object v8

    .line 1646
    .local v8, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "onPublishFailed - statusCode: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1647
    const v9, 0x12090004

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ","

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->ordinal()I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->ordinal()I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1648
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getSipError()I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getErrorDescription()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1647
    invoke-static {v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1650
    sget-object v9, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_RETRY_EXP_BACKOFF:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    if-eq v8, v9, :cond_1

    .line 1651
    iput v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishExpBackOffRetryCount:I

    .line 1653
    :cond_1
    sget-object v9, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUEST_TIMEOUT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    if-eq v8, v9, :cond_2

    .line 1654
    iput v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishRequestTimeout:I

    .line 1656
    :cond_2
    sget-object v9, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_RESPONSE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    if-eq v8, v9, :cond_3

    .line 1657
    iput v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNoResponseCount:I

    .line 1660
    :cond_3
    iget-object v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v9}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v9

    if-eqz v9, :cond_4

    sget-object v9, Lcom/sec/internal/ims/presence/PresenceFailureReason;->CONDITIONAL_REQUEST_FAILED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    if-eq v6, v9, :cond_4

    .line 1661
    const-string v9, "onPublishFailed - remain etag for Kor"

    invoke-static {v5, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 1663
    :cond_4
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->resetPublishEtag(I)V

    .line 1666
    :goto_0
    sget-object v9, Lcom/sec/internal/ims/presence/PresenceModule$7;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$PresenceStatusCode:[I

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->ordinal()I

    move-result v10

    aget v9, v9, v10

    const-string v10, "onPublishFailed: starting error retry ... "

    const/16 v11, 0x1c

    const/4 v12, 0x2

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x3e8

    packed-switch v9, :pswitch_data_0

    goto/16 :goto_2

    .line 1824
    :pswitch_0
    const-string v9, "onPublishFailed: need to perform IMS re-registration"

    invoke-static {v5, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1825
    goto/16 :goto_2

    .line 1808
    :pswitch_1
    const-string v9, "onPublishFailed: PRESENCE_REQUIRE_RETRY_PUBLISH_AFTER"

    invoke-static {v5, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1809
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getRetryAfter()J

    move-result-wide v9

    .line 1810
    .local v9, "retryAfter":J
    cmp-long v11, v9, v13

    if-lez v11, :cond_5

    .line 1811
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onPublishFailed: retry publish after "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v5, v1, v11}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1812
    mul-long v11, v9, v15

    invoke-direct {v0, v11, v12, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    goto/16 :goto_2

    .line 1814
    :cond_5
    iget-object v11, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v11, v12, :cond_6

    .line 1815
    iget-wide v11, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    mul-long/2addr v11, v15

    long-to-double v11, v11

    const-wide v13, 0x3feb333333333333L    # 0.85

    mul-double/2addr v11, v13

    double-to-long v11, v11

    invoke-direct {v0, v11, v12, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    goto/16 :goto_2

    .line 1817
    :cond_6
    iget-wide v11, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    mul-long/2addr v11, v15

    invoke-direct {v0, v11, v12, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    .line 1820
    goto/16 :goto_2

    .line 1803
    .end local v9    # "retryAfter":J
    :pswitch_2
    const-string v9, "onPublishFailed: PRESENCE_REQUIRE_RETRY_PUBLISH"

    invoke-static {v5, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1804
    iget-wide v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    mul-long/2addr v9, v15

    invoke-direct {v0, v9, v10, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    .line 1805
    goto/16 :goto_2

    .line 1793
    :pswitch_3
    const-string v9, "onPublishFailed: vzw default case... "

    invoke-static {v5, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1795
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v9

    invoke-interface {v9, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needUnpublish(I)Z

    move-result v9

    if-eqz v9, :cond_12

    .line 1796
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v11, v9}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_2

    .line 1771
    :pswitch_4
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->isRefresh()Z

    move-result v9

    if-nez v9, :cond_12

    .line 1772
    iget v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNoResponseCount:I

    add-int/2addr v9, v7

    iput v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNoResponseCount:I

    .line 1774
    const-wide/16 v9, 0x0

    .line 1775
    .local v9, "NoResponseRetryTimer":J
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v11

    invoke-interface {v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v11

    new-array v12, v12, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v17, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v17, v12, v4

    sget-object v17, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v17, v12, v7

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 1776
    iget v11, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNoResponseCount:I

    .line 1777
    invoke-static {v1, v11}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->calPublishExponentialBackOffRetryTime(II)J

    move-result-wide v9

    .line 1780
    :cond_7
    const-string/jumbo v11, "ro.ril.svlte1x"

    invoke-static {v11, v4}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 1781
    .local v11, "isSVLTEDevice":Z
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onPublishNoResponse count = "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNoResponseCount:I

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", isSVLTE: "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1784
    cmp-long v4, v9, v13

    if-eqz v4, :cond_8

    .line 1785
    mul-long v12, v9, v15

    invoke-direct {v0, v12, v13, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    goto :goto_1

    .line 1787
    :cond_8
    const-string/jumbo v4, "retry time end for NoResponse... "

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1789
    .end local v9    # "NoResponseRetryTimer":J
    .end local v11    # "isSVLTEDevice":Z
    :goto_1
    goto/16 :goto_2

    .line 1744
    :pswitch_5
    iget v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishExpBackOffRetryCount:I

    add-int/2addr v4, v7

    iput v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishExpBackOffRetryCount:I

    .line 1745
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onPublishFailed: EXP_BACKOFF_RETRY count = "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishExpBackOffRetryCount:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1748
    const-wide/16 v18, 0x0

    .line 1749
    .local v18, "expBackoffRetryTimer":J
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v4

    new-array v9, v12, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v12, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v17, 0x0

    aput-object v12, v9, v17

    sget-object v12, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v12, v9, v7

    invoke-virtual {v4, v9}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 1750
    iget v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishExpBackOffRetryCount:I

    .line 1751
    invoke-static {v1, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->calPublishExponentialBackOffRetryTime(II)J

    move-result-wide v18

    .line 1754
    :cond_9
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needUnpublish(I)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 1755
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v11, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_2

    .line 1756
    :cond_a
    cmp-long v4, v18, v13

    if-eqz v4, :cond_b

    .line 1757
    mul-long v9, v18, v15

    invoke-direct {v0, v9, v10, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    goto/16 :goto_2

    .line 1759
    :cond_b
    invoke-static {v5, v1, v10}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1761
    iget-wide v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    cmp-long v4, v9, v13

    if-eqz v4, :cond_12

    .line 1762
    iget-wide v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    mul-long/2addr v9, v15

    invoke-direct {v0, v9, v10, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    .line 1764
    iput-wide v13, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    goto/16 :goto_2

    .line 1739
    .end local v18    # "expBackoffRetryTimer":J
    :pswitch_6
    iget-wide v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventExpiry:J

    mul-long/2addr v9, v15

    invoke-direct {v0, v9, v10, v7, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startBadEventTimer(JZI)V

    .line 1740
    invoke-virtual {v0, v7, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 1741
    goto/16 :goto_2

    .line 1715
    :pswitch_7
    iget-object v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v9, :cond_d

    .line 1716
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onPublishFailed: oldError = "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOldPublishError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ", newError = "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1718
    iget-boolean v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitImmediateRetry:Z

    if-eqz v4, :cond_c

    iget-object v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOldPublishError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 1719
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 1720
    const-string v4, "onPublishFailed: wait for the publish timer expiry"

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1721
    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitImmediateRetry:Z

    .line 1722
    iput-object v6, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOldPublishError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 1723
    iget-wide v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    mul-long/2addr v9, v15

    invoke-direct {v0, v9, v10, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    .line 1724
    goto/16 :goto_2

    .line 1726
    :cond_c
    iput-boolean v7, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitImmediateRetry:Z

    .line 1727
    iput-object v6, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOldPublishError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 1732
    :cond_d
    :pswitch_8
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getRetryTime()I

    move-result v4

    if-lez v4, :cond_e

    .line 1733
    iget-object v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getRetryTime()I

    move-result v9

    int-to-long v9, v9

    invoke-virtual {v4, v9, v10}, Lcom/sec/ims/presence/PresenceInfo;->setMinExpires(J)V

    .line 1735
    :cond_e
    const/16 v4, 0xf

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v4, v9}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 1736
    goto/16 :goto_2

    .line 1691
    :pswitch_9
    iget v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishRequestTimeout:I

    add-int/2addr v4, v7

    iput v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishRequestTimeout:I

    .line 1692
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onPublishFailed: PRESENCE_REQUEST_TIMEOUT count = "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishRequestTimeout:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1695
    const-wide/16 v18, 0x0

    .line 1696
    .local v18, "RequestTimeoutRetryTimer":J
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v4

    new-array v9, v12, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v12, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/16 v17, 0x0

    aput-object v12, v9, v17

    sget-object v12, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v12, v9, v7

    invoke-virtual {v4, v9}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 1697
    iget v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishRequestTimeout:I

    .line 1698
    invoke-static {v1, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->calPublishExponentialBackOffRetryTime(II)J

    move-result-wide v18

    .line 1701
    :cond_f
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needUnpublish(I)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1702
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v11, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_2

    .line 1703
    :cond_10
    cmp-long v4, v18, v13

    if-eqz v4, :cond_11

    .line 1704
    mul-long v9, v18, v15

    invoke-direct {v0, v9, v10, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    goto :goto_2

    .line 1706
    :cond_11
    invoke-static {v5, v1, v10}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1707
    iget-wide v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    cmp-long v4, v9, v13

    if-eqz v4, :cond_12

    .line 1708
    iget-wide v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    mul-long/2addr v9, v15

    invoke-direct {v0, v9, v10, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->startRetryPublishTimer(JI)V

    .line 1709
    iput-wide v13, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    goto :goto_2

    .line 1686
    .end local v18    # "RequestTimeoutRetryTimer":J
    :pswitch_a
    const-string v4, "onPublishFailed: PRESENCE_NOT_FOUND"

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1687
    invoke-virtual {v0, v7, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 1688
    goto :goto_2

    .line 1682
    :pswitch_b
    const-string v4, "onPublishFailed: PRESENCE_AT_NOT_REGISTERED"

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1683
    goto :goto_2

    .line 1668
    :pswitch_c
    iget v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNotProvisionedCount:I

    add-int/2addr v4, v7

    iput v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNotProvisionedCount:I

    .line 1669
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onPublishFailed: NOT_PROVISIONED count = "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNotProvisionedCount:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1672
    iget-object v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v9, :cond_12

    .line 1673
    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->clearCapabilitiesCache()V

    .line 1674
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/presence/PresenceModule;->triggerOmadmTreeSync()V

    .line 1675
    invoke-virtual {v0, v7, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 1676
    const/4 v4, 0x0

    iput v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNotProvisionedCount:I

    .line 1831
    :cond_12
    :goto_2
    iget-object v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_15

    .line 1832
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v4

    .line 1833
    .local v4, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    iget-object v9, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v9

    invoke-virtual {v4, v9}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v9

    .line 1834
    .local v9, "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v9, :cond_15

    .line 1835
    iget-object v10, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v11, :cond_14

    sget-object v10, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_RE_REGISTRATION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    if-ne v8, v10, :cond_14

    .line 1836
    iget-boolean v10, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitReRegistration:Z

    if-nez v10, :cond_13

    .line 1837
    sget-object v5, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v9, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onPublishError(Lcom/sec/ims/util/SipError;)V

    .line 1838
    iput-boolean v7, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitReRegistration:Z

    goto :goto_3

    .line 1840
    :cond_13
    const-string v7, "onPublishFailed: maintain last IMS registration"

    invoke-static {v5, v1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1841
    const/4 v5, 0x0

    iput-boolean v5, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitReRegistration:Z

    goto :goto_3

    .line 1844
    :cond_14
    new-instance v5, Lcom/sec/ims/util/SipError;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getSipError()I

    move-result v7

    .line 1845
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getErrorDescription()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v5, v7, v10}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 1844
    invoke-virtual {v9, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onPublishError(Lcom/sec/ims/util/SipError;)V

    .line 1850
    .end local v4    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v9    # "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_15
    :goto_3
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getSipError()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PublishPresenceResponse;->getErrorDescription()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v5, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->sendRCSPPubInfoToHQM(ILjava/lang/String;I)Z

    .line 1851
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_7
        :pswitch_8
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onSubscribeComplete(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;Lcom/sec/internal/ims/presence/PresenceResponse;)V
    .locals 9
    .param p1, "subscription"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .param p2, "response"    # Lcom/sec/internal/ims/presence/PresenceResponse;

    .line 2069
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v0

    .line 2070
    .local v0, "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSubscribeComplete: Uri "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getUriList()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " success "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2071
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2070
    const-string v2, "PresenceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2073
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->clearWakeLock()Z

    .line 2075
    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    .line 2076
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-nez v1, :cond_0

    .line 2077
    const-string/jumbo v3, "onSubscribeComplete: mnoStrategy is null."

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2078
    return-void

    .line 2081
    :cond_0
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_1

    .line 2082
    const/4 v2, 0x6

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2083
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->onSubscribeFailed(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;Lcom/sec/internal/ims/presence/PresenceResponse;)V

    goto :goto_0

    .line 2085
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getExpiry()I

    move-result v3

    .line 2086
    .local v3, "expires":I
    if-lez v3, :cond_3

    .line 2087
    invoke-virtual {p1, v4}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2088
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v5, v6, :cond_2

    .line 2089
    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v5, :cond_2

    .line 2090
    const-string/jumbo v5, "onSubscribeComplete: recover polling"

    invoke-static {v2, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2091
    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    invoke-interface {v5, v4, v0}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onPollingRequested(ZI)V

    .line 2094
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isSingleFetch()Z

    move-result v5

    if-nez v5, :cond_4

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v5, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_4

    .line 2095
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onSubscribeComplete: subscription will be terminated after "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2096
    const/16 v2, 0x25

    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    add-int/lit8 v5, v3, 0x1

    int-to-long v5, v5

    const-wide/16 v7, 0x3e8

    mul-long/2addr v5, v7

    invoke-virtual {p0, v2, v5, v6}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    .line 2102
    :cond_3
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2106
    .end local v3    # "expires":I
    :cond_4
    :goto_0
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 2107
    .local v2, "cv":Landroid/content/ContentValues;
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v3

    if-nez v3, :cond_7

    .line 2108
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->isSuccess()Z

    move-result v3

    if-nez v3, :cond_6

    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v3

    const/16 v5, 0x193

    if-eq v3, v5, :cond_5

    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v3

    const/16 v5, 0x194

    if-ne v3, v5, :cond_6

    :cond_5
    goto :goto_1

    .line 2111
    :cond_6
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v5, "RCSF"

    invoke-virtual {v2, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_2

    .line 2109
    :cond_7
    :goto_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v5, "RCSC"

    invoke-virtual {v2, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2113
    :goto_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "overwrite_mode"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2114
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const-string v4, "DRCS"

    invoke-static {v0, v3, v4, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 2116
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->cleanExpiredSubscription()V

    .line 2117
    return-void
.end method

.method private onSubscribeFailed(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;Lcom/sec/internal/ims/presence/PresenceResponse;)V
    .locals 10
    .param p1, "subscription"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .param p2, "response"    # Lcom/sec/internal/ims/presence/PresenceResponse;

    .line 2120
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v0

    .line 2121
    .local v0, "phoneId":I
    invoke-static {v0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    .line 2122
    .local v1, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    const-string v2, "PresenceModule"

    if-nez v1, :cond_0

    .line 2123
    const-string/jumbo v3, "onSubscribeFailed: mnoStrategy is null."

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2124
    return-void

    .line 2127
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 2128
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getReason()Lcom/sec/internal/ims/presence/PresenceFailureReason;

    move-result-object v4

    .line 2127
    const/4 v5, 0x0

    invoke-interface {v1, v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    move-result-object v4

    iput-object v4, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 2130
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onSubscribeFailed - statusCode: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2132
    new-instance v3, Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getSubscriptionId()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Lcom/sec/ims/presence/PresenceInfo;-><init>(Ljava/lang/String;I)V

    .line 2133
    .local v3, "info":Lcom/sec/ims/presence/PresenceInfo;
    new-instance v4, Lcom/sec/ims/presence/ServiceTuple;

    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v6, v6

    const/4 v8, 0x0

    invoke-direct {v4, v6, v7, v8, v8}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 2134
    invoke-virtual {v3, v5}, Lcom/sec/ims/presence/PresenceInfo;->setFetchState(Z)V

    .line 2136
    sget-object v4, Lcom/sec/internal/ims/presence/PresenceModule$7;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$PresenceStatusCode:[I

    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v6, v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->ordinal()I

    move-result v6

    aget v4, v4, v6

    const/16 v6, 0x194

    const/4 v7, 0x1

    if-eq v4, v7, :cond_8

    const/4 v9, 0x2

    if-eq v4, v9, :cond_7

    const/4 v9, 0x3

    if-eq v4, v9, :cond_5

    const/4 v9, 0x4

    if-eq v4, v9, :cond_4

    const/4 v9, 0x6

    if-eq v4, v9, :cond_2

    const/16 v5, 0x8

    if-eq v4, v5, :cond_4

    const/16 v5, 0xf

    if-eq v4, v5, :cond_9

    const/16 v5, 0xa

    if-eq v4, v5, :cond_1

    const/16 v5, 0xb

    if-eq v4, v5, :cond_5

    goto/16 :goto_0

    .line 2177
    :cond_1
    goto/16 :goto_0

    .line 2180
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v2, v4, :cond_3

    .line 2181
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v2, :cond_3

    .line 2182
    invoke-interface {v2, v5, v0}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onPollingRequested(ZI)V

    .line 2185
    :cond_3
    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2186
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getRetryTime()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setExpiry(I)V

    .line 2187
    const/16 v2, 0x20

    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 2188
    goto/16 :goto_0

    .line 2140
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->retrySubcription()V

    .line 2141
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->handleExpBackOffRetry(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)V

    .line 2142
    goto/16 :goto_0

    .line 2147
    :cond_5
    invoke-virtual {v3}, Lcom/sec/ims/presence/PresenceInfo;->clearService()V

    .line 2148
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onSubscribeFailed - PRESENCE_NO_SUBSCRIBE: code : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2149
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " errorReason : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2151
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getErrorDescription()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2148
    invoke-static {v2, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2152
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v2

    if-ne v2, v6, :cond_6

    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getErrorDescription()Ljava/lang/String;

    move-result-object v2

    const-string v4, "isbot"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 2154
    new-instance v2, Lcom/sec/ims/presence/ServiceTuple;

    sget-wide v4, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    invoke-direct {v2, v4, v5, v8, v8}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    goto :goto_0

    .line 2156
    :cond_6
    new-instance v2, Lcom/sec/ims/presence/ServiceTuple;

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v4, v4

    invoke-direct {v2, v4, v5, v8, v8}, Lcom/sec/ims/presence/ServiceTuple;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 2158
    goto :goto_0

    .line 2191
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPendingSubscriptionList:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2192
    goto :goto_0

    .line 2161
    :cond_8
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_9

    .line 2162
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->clearCapabilitiesCache()V

    .line 2163
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->triggerOmadmTreeSync()V

    .line 2164
    invoke-virtual {p0, v7, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 2165
    const-string/jumbo v4, "trigger OMA sync for 403 not provisioned"

    invoke-static {v2, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2166
    goto :goto_0

    .line 2170
    :cond_9
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_a

    .line 2171
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->triggerOmadmTreeSync()V

    .line 2173
    :cond_a
    const-string/jumbo v4, "onSubscribeFailed: for 403 forbidden response"

    invoke-static {v2, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2174
    nop

    .line 2198
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-eqz v2, :cond_b

    .line 2199
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    .line 2200
    .local v2, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v4

    .line 2201
    .local v4, "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v4, :cond_b

    .line 2202
    new-instance v5, Lcom/sec/ims/util/SipError;

    .line 2203
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v8

    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getErrorDescription()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v5, v8, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    .line 2202
    invoke-virtual {v4, v7, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onSubscribeError(ILcom/sec/ims/util/SipError;)V

    .line 2207
    .end local v2    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v4    # "regGov":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_b
    invoke-direct {p0, v3, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onNewPresenceInformation(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2209
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v2

    if-eq v2, v6, :cond_c

    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v2

    const/16 v4, 0x193

    if-eq v2, v4, :cond_c

    .line 2210
    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v2

    invoke-direct {p0, v2, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->sendRCSPSubInfoToHQM(II)Z

    .line 2211
    const v2, 0x12090005

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v6, v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastSubscribeStatusCode:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getSipError()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2213
    :cond_c
    return-void
.end method

.method private onSubscribeListRequested(Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)V
    .locals 3
    .param p1, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p2, "phoneId"    # I

    .line 2250
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    monitor-enter v0

    .line 2251
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2, p1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->subscribe(Ljava/util/List;ZLcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)V

    .line 2252
    monitor-exit v0

    .line 2253
    return-void

    .line 2252
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private onSubscribeRequested(Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;)V
    .locals 2
    .param p1, "request"    # Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;

    .line 2065
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    iget v1, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->phoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mAnonymousFetch:Z

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->subscribe(Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;Z)V

    .line 2066
    return-void
.end method

.method private onSubscribeRetry(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)V
    .locals 19
    .param p1, "s"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 2256
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2257
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getUriList()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2258
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0xd

    const/4 v5, 0x1

    if-le v3, v5, :cond_0

    .line 2259
    iget-object v3, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v12

    .line 2260
    .local v12, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v3, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    sget-object v5, Lcom/sec/ims/presence/Constants$SubscribeEventType;->PRESENCE_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    const/4 v6, 0x1

    .line 2261
    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getSubscriptionId()Ljava/lang/String;

    move-result-object v8

    .line 2262
    invoke-virtual {v12}, Lcom/sec/ims/settings/ImsProfile;->isGzipEnabled()Z

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getExpiry()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v11

    .line 2260
    move-object v4, v2

    invoke-interface/range {v3 .. v11}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->subscribeList(Ljava/util/List;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;Ljava/lang/String;ZII)V

    .line 2263
    .end local v12    # "profile":Lcom/sec/ims/settings/ImsProfile;
    goto :goto_0

    .line 2264
    :cond_0
    iget-object v13, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/sec/ims/util/ImsUri;

    const/4 v15, 0x1

    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v16

    .line 2265
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getSubscriptionId()Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v18

    .line 2264
    invoke-interface/range {v13 .. v18}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->subscribe(Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;Ljava/lang/String;I)V

    .line 2267
    :goto_0
    return-void
.end method

.method private onSubscriptionTerminated(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)V
    .locals 9
    .param p1, "s"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 3243
    const-string v0, "PresenceModule"

    if-nez p1, :cond_0

    .line 3244
    const-string/jumbo v1, "onSubscriptionTerminated: subscription is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3245
    return-void

    .line 3247
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3248
    .local v1, "dropUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getDropUris()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3249
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 3250
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onSubscriptionTerminated: update capabilities for dropped "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " uris"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3251
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    if-eqz v2, :cond_1

    .line 3252
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    int-to-long v4, v0

    sget-object v6, Lcom/sec/internal/ims/options/CapExResult;->SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    const/4 v7, 0x0

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v8

    move-object v3, v1

    invoke-interface/range {v2 .. v8}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onCapabilityUpdate(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;I)V

    .line 3255
    :cond_1
    return-void
.end method

.method private processConfigured(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 458
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mModuleHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/presence/PresenceModule$4;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule$4;-><init>(Lcom/sec/internal/ims/presence/PresenceModule;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 490
    return-void
.end method

.method private processDeregistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 615
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mModuleHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/presence/PresenceModule$6;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule$6;-><init>(Lcom/sec/internal/ims/presence/PresenceModule;Lcom/sec/ims/ImsRegistration;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 635
    return-void
.end method

.method private processRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 534
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mModuleHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sec/internal/ims/presence/PresenceModule$5;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule$5;-><init>(Lcom/sec/internal/ims/presence/PresenceModule;Lcom/sec/ims/ImsRegistration;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 588
    return-void
.end method

.method private removeSubscription(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 2784
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const-string v0, "PresenceModule"

    if-eqz p1, :cond_8

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 2787
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xa

    if-le v1, v2, :cond_1

    .line 2788
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "removeSubscription: uris size is over "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2789
    return-void

    .line 2792
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2794
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/presence/PresenceModule$Subscription;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 2795
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    .line 2797
    .local v1, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->isSingleFetch()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2798
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 2799
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->contains(Lcom/sec/ims/util/ImsUri;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2800
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 2802
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    goto :goto_1

    :cond_3
    goto :goto_3

    .line 2804
    :cond_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 2805
    .restart local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->contains(Lcom/sec/ims/util/ImsUri;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 2806
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->remove(Lcom/sec/ims/util/ImsUri;)V

    .line 2808
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_5
    goto :goto_2

    .line 2810
    .end local v1    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_6
    :goto_3
    goto :goto_0

    .line 2811
    :cond_7
    return-void

    .line 2785
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/presence/PresenceModule$Subscription;>;"
    :cond_8
    :goto_4
    const-string/jumbo v1, "removeSubscription: uris null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2786
    return-void
.end method

.method private resetPublishErrorHandling(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3283
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 3284
    .local v0, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitReRegistration:Z

    .line 3285
    iput-boolean v1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLimitImmediateRetry:Z

    .line 3286
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOldPublishError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 3287
    return-void
.end method

.method private resetPublishEtag(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 2508
    const-string v0, "PresenceModule"

    const-string/jumbo v1, "resetPublishEtag"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2509
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2512
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 2513
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string/jumbo v2, "publish_etag"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2514
    const-string/jumbo v2, "publish_expire_timer"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2516
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2517
    return-void
.end method

.method private saveBadEventTimestamp(JI)V
    .locals 3
    .param p1, "timestamp"    # J
    .param p3, "phoneId"    # I

    .line 3191
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3193
    .local v0, "pref":Landroid/content/SharedPreferences;
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-wide p1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastBadEventTimestamp:J

    .line 3195
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 3196
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "BadEventTimestamp"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 3197
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3198
    return-void
.end method

.method private savePublishETag(Ljava/lang/String;JI)V
    .locals 4
    .param p1, "eTag"    # Ljava/lang/String;
    .param p2, "expireTimer"    # J
    .param p4, "phoneId"    # I

    .line 2496
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2499
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 2500
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string/jumbo v2, "publish_etag"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 2501
    const-string/jumbo v2, "publish_expire_timer"

    invoke-interface {v1, v2, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 2503
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "savePublishETag eTag:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " expireTimer:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PresenceModule"

    invoke-static {v3, p4, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2504
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2505
    return-void
.end method

.method private savePublishTimestamp(JI)V
    .locals 4
    .param p1, "timestamp"    # J
    .param p3, "phoneId"    # I

    .line 2468
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2471
    .local v0, "pref":Landroid/content/SharedPreferences;
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-wide p1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    .line 2473
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 2474
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string/jumbo v2, "publish_timeout"

    invoke-interface {v1, v2, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 2475
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "savePublishTimestamp publish_timeout:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PresenceModule"

    invoke-static {v3, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2476
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2477
    return-void
.end method

.method private saveRandomTupleId(JLjava/lang/String;I)V
    .locals 3
    .param p1, "feature"    # J
    .param p3, "tupleId"    # Ljava/lang/String;
    .param p4, "phoneId"    # I

    .line 674
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "presence_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 676
    .local v0, "pref":Landroid/content/SharedPreferences;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tupleId_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 677
    .local v1, "key":Ljava/lang/String;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 678
    .local v2, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v2, v1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 680
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 681
    return-void
.end method

.method private sendRCSPPubInfoToHQM(ILjava/lang/String;I)Z
    .locals 3
    .param p1, "publishErrorCode"    # I
    .param p2, "publishErrorReason"    # Ljava/lang/String;
    .param p3, "phoneId"    # I

    .line 1860
    if-gez p3, :cond_0

    .line 1861
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendRCSPPubInfoToHQM : phoneId is invaild "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1862
    const/4 p3, 0x0

    .line 1865
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1866
    .local v0, "rcsmKeys":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ERRC"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1867
    const-string v1, "ERES"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1869
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const-string v2, "RCSP"

    invoke-static {v1, v2, p3, v0}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->sendRCSInfoToHQM(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;)Z

    move-result v1

    return v1
.end method

.method private sendRCSPSubInfoToHQM(II)Z
    .locals 3
    .param p1, "subscribeErrorCode"    # I
    .param p2, "phoneId"    # I

    .line 1878
    if-gez p2, :cond_0

    .line 1879
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendRCSPSubInfoToHQM : phoneId is invaild "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1880
    const/4 p2, 0x0

    .line 1883
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1884
    .local v0, "rcsmKeys":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "SERR"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1886
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const-string v2, "RCSP"

    invoke-static {v1, v2, p2, v0}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent;->sendRCSInfoToHQM(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;)Z

    move-result v1

    return v1
.end method

.method private setBadEventProgress(ZI)V
    .locals 2
    .param p1, "mode"    # Z
    .param p2, "phoneId"    # I

    .line 3182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setBadEventProgress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3183
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-boolean p1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventProgress:Z

    .line 3184
    return-void
.end method

.method private setServiceVersion()V
    .locals 4

    .line 2706
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2707
    .local v0, "svMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_EXTENDED_MSG:J

    invoke-static {v1, v2}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTuple(J)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v1

    .line 2708
    .local v1, "botMsg":Lcom/sec/ims/presence/ServiceTuple;
    iget-object v2, v1, Lcom/sec/ims/presence/ServiceTuple;->version:Ljava/lang/String;

    const-string/jumbo v3, "xbotmessage"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2709
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/4 v3, 0x0

    invoke-interface {v2, v3, v0}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->updateServiceVersion(ILjava/util/HashMap;)V

    .line 2710
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setServiceVersion: xbotmessage "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/sec/ims/presence/ServiceTuple;->version:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PresenceModule"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2711
    return-void
.end method

.method private startBadEventTimer(JZI)V
    .locals 6
    .param p1, "millis"    # J
    .param p3, "needSaveTime"    # Z
    .param p4, "phoneId"    # I

    .line 1890
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startBadEventTimer: millis "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p4, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1892
    invoke-virtual {p0, p4}, Lcom/sec/internal/ims/presence/PresenceModule;->getBadEventProgress(I)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 1893
    const-string/jumbo v0, "startBadEventTimer: BadEvent in progress"

    invoke-static {v1, p4, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1894
    return-void

    .line 1897
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p4}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_1

    .line 1898
    invoke-direct {p0, p4}, Lcom/sec/internal/ims/presence/PresenceModule;->stopBadEventTimer(I)V

    .line 1901
    :cond_1
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_2

    .line 1902
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.internal.ims.presence.bad_event_timeout"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1903
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "sim_slot_id"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1905
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p4}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const/high16 v5, 0x8000000

    invoke-static {v3, v4, v0, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    iput-object v3, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventIntent:Landroid/app/PendingIntent;

    .line 1908
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p4}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventIntent:Landroid/app/PendingIntent;

    invoke-static {v1, v3, p1, p2}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 1910
    invoke-direct {p0, v2, p4}, Lcom/sec/internal/ims/presence/PresenceModule;->setBadEventProgress(ZI)V

    .line 1911
    if-ne p3, v2, :cond_2

    .line 1912
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-direct {p0, v1, v2, p4}, Lcom/sec/internal/ims/presence/PresenceModule;->saveBadEventTimestamp(JI)V

    .line 1915
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_2
    return-void
.end method

.method private startPublishTimer(I)V
    .locals 9
    .param p1, "phoneId"    # I

    .line 847
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPollingIntent:Landroid/app/PendingIntent;

    const-string v1, "PresenceModule"

    if-eqz v0, :cond_0

    .line 848
    const-string/jumbo v0, "startPublishTimer: PublishTimer is already running. Stopping it."

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 849
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->stopPublishTimer(I)V

    .line 852
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v2, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    .line 854
    .local v2, "delay":J
    const/4 v0, 0x0

    .line 855
    .local v0, "extendedPulishTimerCond":Z
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v6, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const/4 v6, 0x1

    sget-object v8, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v8, v5, v6

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 856
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 857
    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v4}, Lcom/sec/ims/presence/PresenceInfo;->getServiceList()Ljava/util/List;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->isExtendedPublishTimerCond(ILjava/util/List;)Z

    move-result v0

    .line 860
    :cond_1
    if-eqz v0, :cond_2

    .line 861
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v2, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimerExtended:J

    .line 864
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startPublishTimer: PublishTimer "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " sec"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 867
    new-instance v1, Landroid/content/Intent;

    const-string v4, "com.sec.internal.ims.presence.publish_timeout"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 868
    .local v1, "intent":Landroid/content/Intent;
    const-string/jumbo v4, "sim_slot_id"

    invoke-virtual {v1, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 870
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const/high16 v6, 0x8000000

    invoke-static {v5, v7, v1, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPollingIntent:Landroid/app/PendingIntent;

    .line 873
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v5, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPollingIntent:Landroid/app/PendingIntent;

    const-wide/16 v6, 0x3e8

    mul-long/2addr v6, v2

    invoke-static {v4, v5, v6, v7}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 874
    return-void
.end method

.method private startRetryPublishTimer(JI)V
    .locals 7
    .param p1, "millis"    # J
    .param p3, "phoneId"    # I

    .line 1945
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startRetryPublishTimer: millis "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1947
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->stopPublishTimer(I)V

    .line 1950
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 1951
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->stopRetryPublishTimer(I)V

    .line 1954
    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    .line 1955
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    cmp-long v2, p1, v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 1956
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const/4 v4, 0x1

    iput-boolean v4, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->ongoingPublishErrRetry:Z

    goto :goto_0

    .line 1958
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-boolean v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->ongoingPublishErrRetry:Z

    .line 1961
    :goto_0
    new-instance v2, Landroid/content/Intent;

    const-string v4, "com.sec.internal.ims.presence.retry_publish"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1962
    .local v2, "intent":Landroid/content/Intent;
    const-string/jumbo v4, "sim_slot_id"

    invoke-virtual {v2, v4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1964
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const/high16 v6, 0x8000000

    invoke-static {v5, v3, v2, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    iput-object v3, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    .line 1967
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    invoke-static {v3, v4, p1, p2}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 1970
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1971
    invoke-direct {p0, v0, v1, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->savePublishTimestamp(JI)V

    .line 1974
    .end local v2    # "intent":Landroid/content/Intent;
    :cond_2
    return-void
.end method

.method private startSubscribeRetryTimer(JLjava/lang/String;I)V
    .locals 6
    .param p1, "millis"    # J
    .param p3, "subscriptionId"    # Ljava/lang/String;
    .param p4, "phoneId"    # I

    .line 1988
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startSubscribeRetryTimer: millis "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", subscriptionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1990
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryList:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/PendingIntent;

    .line 1991
    .local v0, "subscribeRetryIntent":Landroid/app/PendingIntent;
    if-eqz v0, :cond_0

    .line 1992
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 1993
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryList:Ljava/util/Map;

    invoke-interface {v1, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1996
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sec.internal.ims.presence.retry_subscribe"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1997
    .local v1, "intent":Landroid/content/Intent;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "urn:subscriptionid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 2000
    .local v2, "uri":Landroid/net/Uri;
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 2001
    const-string v3, "KEY_SUBSCRIPTION_ID"

    invoke-virtual {v1, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2002
    const-string v3, "KEY_PHONE_ID"

    invoke-virtual {v1, v3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2004
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const/4 v4, 0x0

    const/high16 v5, 0x8000000

    invoke-static {v3, v4, v1, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 2007
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    invoke-static {v3, v0, p1, p2}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 2008
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryList:Ljava/util/Map;

    invoke-interface {v3, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2009
    return-void
.end method

.method private stopBadEventTimer(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1918
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x1e

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 1920
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventIntent:Landroid/app/PendingIntent;

    const-string v1, "PresenceModule"

    if-nez v0, :cond_0

    .line 1921
    const-string/jumbo v0, "stopBadEventTimer: BadEventExitTimer is not running."

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1922
    return-void

    .line 1925
    :cond_0
    const-string/jumbo v0, "stopBadEventTimer"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1927
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 1928
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventIntent:Landroid/app/PendingIntent;

    .line 1930
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->setBadEventProgress(ZI)V

    .line 1931
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->saveBadEventTimestamp(JI)V

    .line 1932
    return-void
.end method

.method private stopPublishTimer(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 877
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPollingIntent:Landroid/app/PendingIntent;

    const-string v1, "PresenceModule"

    if-nez v0, :cond_0

    .line 878
    const-string/jumbo v0, "stopPublishTimer: PublishTimer is not running."

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 879
    return-void

    .line 882
    :cond_0
    const-string/jumbo v0, "stopPublishTimer:"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 884
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPollingIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 885
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPollingIntent:Landroid/app/PendingIntent;

    .line 886
    return-void
.end method

.method private stopSubscribeRetryTimer(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 2012
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 2013
    .local v0, "keyset":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 2015
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2016
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2017
    .local v2, "subscriptionId":Ljava/lang/String;
    invoke-direct {p0, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->getSubscription(Ljava/lang/String;I)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v3

    .line 2018
    .local v3, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getPhoneid()I

    move-result v4

    if-ne v4, p1, :cond_0

    .line 2019
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscribeRetryList:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/PendingIntent;

    .line 2020
    .local v4, "subscribeRetryIntent":Landroid/app/PendingIntent;
    iget-object v5, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 2021
    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2022
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 2024
    .end local v2    # "subscriptionId":Ljava/lang/String;
    .end local v3    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .end local v4    # "subscribeRetryIntent":Landroid/app/PendingIntent;
    :cond_0
    goto :goto_0

    .line 2025
    :cond_1
    const-string v2, "PresenceModule"

    const-string/jumbo v3, "stopSubscribeRetryTimer"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2026
    return-void
.end method

.method private translateToCapExResult(Lcom/sec/ims/presence/PresenceInfo;Lcom/sec/ims/util/ImsUri;JLcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;)Lcom/sec/internal/ims/options/CapExResult;
    .locals 3
    .param p1, "info"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "features"    # J
    .param p5, "statusCode"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    .line 2864
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->getPhoneId()I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, p2, v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->getSubscription(Lcom/sec/ims/util/ImsUri;ZI)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v0

    .line 2865
    .local v0, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    invoke-virtual {p1}, Lcom/sec/ims/presence/PresenceInfo;->isFetchSuccess()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2866
    if-eqz v0, :cond_0

    .line 2867
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 2868
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    .local v1, "result":Lcom/sec/internal/ims/options/CapExResult;
    goto :goto_0

    .line 2870
    .end local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->POLLING_SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    .restart local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    goto :goto_0

    .line 2873
    .end local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_NOT_REGISTERED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    if-ne p5, v1, :cond_2

    .line 2874
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/options/CapExResult;

    .restart local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    goto :goto_0

    .line 2875
    .end local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    :cond_2
    if-eqz v0, :cond_3

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v1, v1

    invoke-static {p3, p4, v1, v2}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2876
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    .restart local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    goto :goto_0

    .line 2877
    .end local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    :cond_3
    if-eqz v0, :cond_4

    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    invoke-static {p3, p4, v1, v2}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2878
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    .restart local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    goto :goto_0

    .line 2880
    .end local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    .line 2883
    .restart local v1    # "result":Lcom/sec/internal/ims/options/CapExResult;
    :goto_0
    return-object v1
.end method

.method private triggerOmadmTreeSync()V
    .locals 2

    .line 1530
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.sdm.START_DM_SYNC_SESSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1531
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.samsung.sdm"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1532
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 1533
    return-void
.end method

.method private updateFeatures(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 493
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEnabledFeatures:[J

    const-wide/16 v1, 0x0

    aput-wide v1, v0, p1

    .line 494
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "presence"

    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 495
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEnabledFeatures:[J

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_PRESENCE_DISCOVERY:I

    int-to-long v1, v1

    aput-wide v1, v0, p1

    .line 497
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mHasSocialPresenceSupport:Z

    if-eqz v0, :cond_0

    .line 498
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEnabledFeatures:[J

    aget-wide v1, v0, p1

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_SOCIAL_PRESENCE:I

    int-to-long v3, v3

    or-long/2addr v1, v3

    aput-wide v1, v0, p1

    .line 501
    :cond_0
    return-void
.end method

.method private updatePresenceDatabase(Ljava/util/List;Lcom/sec/ims/presence/PresenceInfo;I)V
    .locals 8
    .param p2, "info"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/presence/PresenceInfo;",
            "I)V"
        }
    .end annotation

    .line 1352
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->checkModuleReady(I)Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz p1, :cond_6

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1355
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updatePresenceDatabase: uris "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1357
    move-object v0, p2

    .line 1359
    .local v0, "newInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 1360
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v4, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    .line 1361
    .local v4, "telUri":Lcom/sec/ims/util/ImsUri;
    const/4 v5, 0x0

    .line 1362
    .local v5, "cacheInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->isFetchSuccess()Z

    move-result v6

    if-nez v6, :cond_2

    .line 1364
    invoke-virtual {p0, v4, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->getPresenceInfo(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v0

    .line 1365
    if-nez v0, :cond_1

    .line 1366
    new-instance v6, Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getSubscriptionId()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7, p3}, Lcom/sec/ims/presence/PresenceInfo;-><init>(Ljava/lang/String;I)V

    move-object v0, v6

    goto :goto_1

    .line 1367
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_2

    .line 1368
    const-string/jumbo v6, "updatePresenceDatabase: skip..."

    invoke-static {v1, p3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1369
    goto :goto_0

    .line 1374
    :cond_2
    :goto_1
    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    if-eqz v6, :cond_3

    .line 1375
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v6

    .line 1376
    .local v6, "cap":Lcom/sec/ims/options/Capabilities;
    if-eqz v6, :cond_3

    .line 1377
    invoke-virtual {v6}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v7

    .line 1378
    .local v7, "contactId":Ljava/lang/String;
    if-eqz v7, :cond_3

    .line 1379
    invoke-virtual {v0, v7}, Lcom/sec/ims/presence/PresenceInfo;->setContactId(Ljava/lang/String;)V

    .line 1386
    .end local v6    # "cap":Lcom/sec/ims/options/Capabilities;
    .end local v7    # "contactId":Ljava/lang/String;
    :cond_3
    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v6, v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v5

    .line 1387
    if-eqz v5, :cond_4

    .line 1390
    invoke-virtual {v5}, Lcom/sec/ims/presence/PresenceInfo;->getId()J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Lcom/sec/ims/presence/PresenceInfo;->setId(J)V

    .line 1394
    :cond_4
    invoke-virtual {v4}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/ims/presence/PresenceInfo;->setTelUri(Ljava/lang/String;)V

    .line 1395
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/ims/presence/PresenceInfo;->setUri(Ljava/lang/String;)V

    .line 1396
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getServiceList()Ljava/util/List;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/ims/presence/PresenceInfo;->addService(Ljava/util/List;)V

    .line 1400
    iget-object v6, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v6, v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v6, v4, v0}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->update(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/PresenceInfo;)V

    .line 1401
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "telUri":Lcom/sec/ims/util/ImsUri;
    .end local v5    # "cacheInfo":Lcom/sec/ims/presence/PresenceInfo;
    goto/16 :goto_0

    .line 1402
    :cond_5
    return-void

    .line 1353
    .end local v0    # "newInfo":Lcom/sec/ims/presence/PresenceInfo;
    :cond_6
    :goto_2
    return-void
.end method


# virtual methods
.method public addContactToSpecificList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;Landroid/os/Message;)V
    .locals 4
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 1240
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addContactToSpecificList: ListType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1242
    if-nez p3, :cond_0

    .line 1243
    const/16 v0, 0x15

    invoke-virtual {p1}, Lcom/sec/ims/presence/Constants$ListType;->ordinal()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p3

    .line 1245
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCompleteMessages:Ljava/util/Map;

    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1247
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->getRegistrationInfo()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1248
    .local v0, "imsRegistration":Lcom/sec/ims/ImsRegistration;
    if-eqz v0, :cond_2

    .line 1249
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-nez v2, :cond_1

    .line 1250
    const-string v2, "addContactToSpecificList: mUriGenerator is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    return-void

    .line 1253
    :cond_1
    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object p2

    goto :goto_0

    .line 1255
    :cond_2
    const-string v2, "addContactToSpecificList: imsRegistration is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1257
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    invoke-interface {v1, p2, p1, p3}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->addContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    .line 1258
    return-void
.end method

.method public block(Lcom/sec/ims/util/ImsUri;)V
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 1308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "block: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1310
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object p1

    .line 1312
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    sget-object v1, Lcom/sec/ims/presence/Constants$ListType;->RCS_REVOKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 1313
    const/16 v2, 0x18

    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 1312
    invoke-interface {v0, p1, v1, v2}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->addContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    .line 1314
    return-void
.end method

.method public clearPresenceInfo(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3278
    const-string v0, "PresenceModule"

    const-string v1, "clearPresenceInfo"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3279
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->clear()V

    .line 3280
    return-void
.end method

.method public deRegisterService(Ljava/util/List;I)V
    .locals 9
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 3107
    .local p1, "serviceIdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v0, "PresenceModule"

    const-string v1, "deRegisterService"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3109
    const/4 v0, 0x0

    .line 3111
    .local v0, "isRemoved":Z
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3112
    .local v2, "s":Ljava/lang/String;
    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 3113
    .local v3, "list":[Ljava/lang/String;
    const/4 v4, 0x0

    aget-object v4, v3, v4

    .line 3114
    .local v4, "serviceId":Ljava/lang/String;
    const/4 v5, 0x1

    aget-object v5, v3, v5

    .line 3115
    .local v5, "version":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "deRegisterService: serviceId["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "], version: ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PresenceModule"

    invoke-static {v7, p2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3117
    const/4 v6, 0x0

    check-cast v6, [Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTuple(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v6

    .line 3119
    .local v6, "tuple":Lcom/sec/ims/presence/ServiceTuple;
    if-eqz v6, :cond_0

    .line 3120
    const-string v7, "PresenceModule"

    const-string v8, "deRegisterService: valid service tuple"

    invoke-static {v7, p2, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3121
    iget-object v7, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v7, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v7, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    monitor-enter v7

    .line 3122
    :try_start_0
    iget-object v8, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v8, v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v8, v6}, Lcom/sec/ims/presence/PresenceInfo;->removeService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 3123
    monitor-exit v7

    .line 3124
    const/4 v0, 0x1

    goto :goto_1

    .line 3123
    :catchall_0
    move-exception v1

    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 3126
    :cond_0
    const-string v7, "PresenceModule"

    const-string v8, "deRegisterService: not a valid service tuple"

    invoke-static {v7, p2, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 3128
    .end local v2    # "s":Ljava/lang/String;
    .end local v3    # "list":[Ljava/lang/String;
    .end local v4    # "serviceId":Ljava/lang/String;
    .end local v5    # "version":Ljava/lang/String;
    .end local v6    # "tuple":Lcom/sec/ims/presence/ServiceTuple;
    :goto_1
    goto :goto_0

    .line 3130
    :cond_1
    if-eqz v0, :cond_2

    .line 3131
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xf

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 3132
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 3134
    :cond_2
    return-void
.end method

.method public dump()V
    .locals 3

    .line 3306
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

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 3307
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 3308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Publish History"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->dumpToString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 3309
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 3310
    return-void
.end method

.method public getBadEventProgress(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 3187
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventProgress:Z

    return v0
.end method

.method public getOwnPresenceInfo(I)Lcom/sec/ims/presence/PresenceInfo;
    .locals 2
    .param p1, "phoneId"    # I

    .line 890
    const-string v0, "PresenceModule"

    const-string v1, "getOwnPresenceInfo"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 892
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    return-object v0
.end method

.method public getParalysed(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 1348
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mParalysed:Z

    return v0
.end method

.method public getPresenceInfo(Lcom/sec/ims/util/ImsUri;I)Lcom/sec/ims/presence/PresenceInfo;
    .locals 2
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "phoneId"    # I

    .line 897
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPresenceInfo: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 899
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v0

    return-object v0
.end method

.method public getPresenceInfoByContactId(Ljava/lang/String;I)Lcom/sec/ims/presence/PresenceInfo;
    .locals 4
    .param p1, "contactId"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 903
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPresenceInfoByContactId: contactId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 905
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/options/ContactCache;->getNumberlistByContactId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 906
    .local v0, "normalizedNubmerList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 907
    const-string v3, "getPresenceInfoByContactId: not found."

    invoke-static {v1, p2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 908
    return-object v2

    .line 911
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 912
    const-string v3, "getPresenceInfoByContactId: Contact without number, this shouldn\'t happen"

    invoke-static {v1, p2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 914
    return-object v2

    .line 916
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tel:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 918
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v2

    return-object v2
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 357
    const-string/jumbo v0, "presence"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSupportFeature(I)J
    .locals 2
    .param p1, "phoneId"    # I

    .line 3260
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEnabledFeatures:[J

    aget-wide v0, v0, p1

    return-wide v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 2715
    const/16 v0, 0xa

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 2716
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 2562
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 2563
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 2564
    .local v0, "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: msg "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceModule"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2568
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v3, 0x1

    if-eq v1, v3, :cond_2

    const/16 v3, 0x1e

    if-eq v1, v3, :cond_1

    const/16 v3, 0x25

    if-eq v1, v3, :cond_0

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    goto/16 :goto_0

    .line 2692
    :pswitch_0
    const-string v1, "WakeLock Timeout"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2693
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->clearWakeLock()Z

    .line 2694
    goto/16 :goto_0

    .line 2686
    :pswitch_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/ims/presence/PresenceInfo;

    .line 2687
    .local v1, "info":Lcom/sec/ims/presence/PresenceInfo;
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 2688
    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onNewPresenceInformation(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2689
    goto/16 :goto_0

    .line 2605
    .end local v1    # "info":Lcom/sec/ims/presence/PresenceInfo;
    :pswitch_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->onSubscribeRetry(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)V

    .line 2606
    goto/16 :goto_0

    .line 2677
    :pswitch_3
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->unpublish(I)V

    .line 2678
    goto/16 :goto_0

    .line 2672
    :pswitch_4
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/ims/presence/PresenceInfo;

    .line 2673
    .restart local v1    # "info":Lcom/sec/ims/presence/PresenceInfo;
    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onMyProfileChanged(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2674
    goto/16 :goto_0

    .line 2642
    .end local v1    # "info":Lcom/sec/ims/presence/PresenceInfo;
    :pswitch_5
    goto/16 :goto_0

    .line 2657
    :pswitch_6
    goto/16 :goto_0

    .line 2653
    :pswitch_7
    goto/16 :goto_0

    .line 2645
    :pswitch_8
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2646
    .local v1, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_3

    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/presence/XdmResponse;

    invoke-virtual {v2}, Lcom/sec/ims/presence/XdmResponse;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2647
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    sget-object v4, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->deleteContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    goto/16 :goto_0

    .line 2631
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_9
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2632
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 2633
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_3

    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/presence/XdmResponse;

    invoke-virtual {v2}, Lcom/sec/ims/presence/XdmResponse;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2634
    new-instance v2, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;

    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    sget-object v4, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;-><init>(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)V

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 2636
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mAnonymousFetch:Z

    .line 2634
    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->subscribe(Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;Z)V

    goto/16 :goto_0

    .line 2628
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_a
    goto/16 :goto_0

    .line 2589
    :pswitch_b
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 2590
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onSubscribeListRequested(Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)V

    .line 2591
    goto/16 :goto_0

    .line 2585
    :pswitch_c
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->onSubscribeRequested(Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;)V

    .line 2586
    goto/16 :goto_0

    .line 2667
    :pswitch_d
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2668
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {p0, v2, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onNewWatcherInformation(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2669
    goto/16 :goto_0

    .line 2661
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2662
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/ims/presence/PresenceInfo;

    .line 2663
    .local v2, "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-virtual {v2}, Lcom/sec/ims/presence/PresenceInfo;->getPhoneId()I

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->onNewPresenceInformation(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2664
    goto/16 :goto_0

    .line 2619
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    :pswitch_f
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2620
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceResponse;

    .line 2621
    .local v2, "presenceResponse":Lcom/sec/internal/ims/presence/PresenceResponse;
    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/PresenceResponse;->getPhoneId()I

    move-result v0

    .line 2622
    invoke-direct {p0, v2, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onPublishComplete(Lcom/sec/internal/ims/presence/PresenceResponse;I)V

    .line 2623
    goto :goto_0

    .line 2575
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    .end local v2    # "presenceResponse":Lcom/sec/internal/ims/presence/PresenceResponse;
    :pswitch_10
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2576
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->publish(Lcom/sec/ims/presence/PresenceInfo;I)V

    .line 2577
    goto :goto_0

    .line 2614
    :pswitch_11
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2616
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    goto :goto_0

    .line 2609
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_12
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2610
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceResponse;

    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->onSubscribeComplete(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;Lcom/sec/internal/ims/presence/PresenceResponse;)V

    .line 2611
    goto :goto_0

    .line 2600
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_13
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2602
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    goto :goto_0

    .line 2595
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_14
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/util/AsyncResult;

    .line 2597
    .restart local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    goto :goto_0

    .line 2571
    .end local v1    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_15
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mTranslation:Lcom/sec/internal/ims/presence/PresenceTranslation;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Landroid/content/Intent;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/presence/PresenceTranslation;->handleIntent(Landroid/content/Intent;)V

    .line 2572
    goto :goto_0

    .line 2697
    :cond_0
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->onSubscriptionTerminated(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)V

    .line 2698
    goto :goto_0

    .line 2681
    :cond_1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2682
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onBadEventTimeout(I)V

    .line 2683
    goto :goto_0

    .line 2580
    :cond_2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2581
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->onPeriodicPublish(I)V

    .line 2582
    nop

    .line 2703
    :cond_3
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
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
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x20
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public init()V
    .locals 5

    .line 382
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 383
    const-string v0, "PresenceModule"

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getPresenceHandler()Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    .line 386
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/4 v2, 0x0

    const/16 v3, 0x11

    invoke-interface {v1, p0, v3, v2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->registerForPresenceInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 387
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/16 v3, 0x12

    invoke-interface {v1, p0, v3, v2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->registerForWatcherInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 388
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/16 v3, 0x10

    invoke-interface {v1, p0, v3, v2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->registerForPublishFailure(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 390
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getXdmHandler()Lcom/sec/internal/ims/presence/IXdmStackInterface;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    .line 392
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getPhonebook()Lcom/sec/internal/ims/options/ContactCache;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    .line 393
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache()Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 396
    const/4 v1, 0x0

    .local v1, "phoneId":I
    :goto_0
    iget v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPhoneCount:I

    if-ge v1, v2, :cond_0

    .line 397
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->loadPublishTimestamp(I)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    .line 398
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->loadBadEventTimestamp(I)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastBadEventTimestamp:J

    .line 396
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 401
    .end local v1    # "phoneId":I
    :cond_0
    new-instance v1, Landroid/os/HandlerThread;

    const/16 v2, 0xa

    const-string v3, "BackgroundHandler"

    invoke-direct {v1, v3, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 403
    .local v1, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 404
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceUploadHandler:Landroid/os/Handler;

    .line 406
    new-instance v2, Landroid/os/HandlerThread;

    invoke-direct {v2, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    .line 407
    .local v0, "moduleThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 408
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mModuleHandler:Landroid/os/Handler;

    .line 411
    return-void
.end method

.method public invite(Lcom/sec/ims/util/ImsUri;)V
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 1288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "invite: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1290
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object p1

    .line 1292
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    sget-object v1, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    const/4 v2, 0x0

    invoke-interface {v0, p1, v1, v2}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->addContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    .line 1293
    return-void
.end method

.method public isOwnCapPublished()Z
    .locals 2

    .line 3238
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 3239
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    return v1
.end method

.method public isReadyToRequest(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 655
    invoke-static {p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 656
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-nez v0, :cond_0

    .line 657
    const-string v1, "PresenceModule"

    const-string v2, "isReadyToRequest: mnoStrategy null"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 658
    const/4 v1, 0x0

    return v1

    .line 661
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->getParalysed(I)Z

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isPresenceReadyToRequest(ZZ)Z

    move-result v1

    return v1
.end method

.method public loadThirdPartyServiceTuples(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/presence/ServiceTuple;",
            ">;)V"
        }
    .end annotation

    .line 3137
    .local p1, "tupleList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/ServiceTuple;>;"
    const-string v0, "PresenceModule"

    const-string v1, "loadThirdPartyServiceTuples"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3138
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/presence/ServiceTuple;

    .line 3139
    .local v1, "st":Lcom/sec/ims/presence/ServiceTuple;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mServiceTupleList:Ljava/util/List;

    monitor-enter v2

    .line 3140
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mServiceTupleList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3141
    monitor-exit v2

    .line 3142
    .end local v1    # "st":Lcom/sec/ims/presence/ServiceTuple;
    goto :goto_0

    .line 3141
    .restart local v1    # "st":Lcom/sec/ims/presence/ServiceTuple;
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 3143
    .end local v1    # "st":Lcom/sec/ims/presence/ServiceTuple;
    :cond_0
    return-void
.end method

.method public onConfigured(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 453
    const-string v0, "PresenceModule"

    const-string v1, "onConfigured:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 454
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->processConfigured(I)V

    .line 455
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 609
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 610
    const-string v0, "PresenceModule"

    const-string v1, "onDeregistered:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->processDeregistered(Lcom/sec/ims/ImsRegistration;)V

    .line 612
    return-void
.end method

.method public onDeregistering(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 592
    const-string v0, "PresenceModule"

    const-string v1, "onDeregistering:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    if-eqz p1, :cond_1

    .line 595
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 596
    .local v0, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 597
    return-void

    .line 599
    :cond_0
    const/16 v1, 0xf

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 601
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 602
    const/16 v1, 0x1c

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 605
    .end local v0    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    return-void
.end method

.method onEABPublishComplete(Lcom/sec/internal/ims/presence/PresenceResponse;)V
    .locals 3
    .param p1, "result"    # Lcom/sec/internal/ims/presence/PresenceResponse;

    .line 3082
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    iget v1, p1, Lcom/sec/internal/ims/presence/PresenceResponse;->mSipErrorCode:I

    iget v2, p1, Lcom/sec/internal/ims/presence/PresenceResponse;->mPhoneId:I

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/options/ICapabilityEventListener;->onCapabilityAndAvailabilityPublished(II)V

    .line 3083
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 528
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 529
    const-string v0, "PresenceModule"

    const-string v1, "onRegistered:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->processRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 531
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 376
    const-string v0, "PresenceModule"

    const-string v1, "onServiceSwitched:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 377
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->updateFeatures(I)V

    .line 378
    return-void
.end method

.method public onSimChanged(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 639
    const-string v0, "PresenceModule"

    const-string/jumbo v1, "onSimChanged:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 640
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->clearPresenceInfo(I)V

    .line 642
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->setBadEventProgress(ZI)V

    .line 643
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->saveBadEventTimestamp(JI)V

    .line 644
    return-void
.end method

.method public publish(Lcom/sec/ims/presence/PresenceInfo;I)V
    .locals 20
    .param p1, "info"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p2, "phoneId"    # I

    .line 1110
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    .line 1111
    .local v3, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v4

    const-string v5, "PresenceModule"

    if-eqz v4, :cond_9

    if-eqz v3, :cond_9

    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-nez v4, :cond_0

    goto/16 :goto_3

    .line 1119
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "publish: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1121
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v6, 0xf

    invoke-virtual {v0, v6, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 1122
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->stopPublishTimer(I)V

    .line 1123
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->stopRetryPublishTimer(I)V

    .line 1125
    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1126
    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v7, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1127
    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v9, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    .line 1125
    invoke-interface {v3, v7, v8, v9, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->calThrottledPublishRetryDelayTime(JJ)J

    move-result-wide v7

    .line 1128
    .local v7, "throttleRetry":J
    const-wide/16 v9, 0x0

    cmp-long v4, v7, v9

    if-lez v4, :cond_1

    .line 1129
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v6, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v0, v4, v7, v8}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1130
    return-void

    .line 1133
    :cond_1
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->checkIfValidEtag(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1134
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "valid etag, setting to "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->getPublishETag(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1135
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->getPublishETag(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/sec/ims/presence/PresenceInfo;->setEtag(Ljava/lang/String;)V

    goto :goto_0

    .line 1137
    :cond_2
    const-string v4, "not valid etag"

    invoke-static {v5, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1138
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lcom/sec/ims/presence/PresenceInfo;->setEtag(Ljava/lang/String;)V

    .line 1141
    :goto_0
    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v4, v1}, Lcom/sec/ims/presence/PresenceInfo;->update(Lcom/sec/ims/presence/PresenceInfo;)V

    .line 1143
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    .line 1144
    .local v4, "current":Ljava/util/Date;
    iget-object v11, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v11, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v11, v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mFirstPublish:Z

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-ne v11, v13, :cond_3

    iget-object v11, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v11, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v14, v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventExpiry:J

    cmp-long v11, v14, v9

    if-eqz v11, :cond_3

    .line 1145
    iget-object v11, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1146
    invoke-virtual {v11, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v14, v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastBadEventTimestamp:J

    iget-object v11, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v11, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    move-wide/from16 v16, v7

    .end local v7    # "throttleRetry":J
    .local v16, "throttleRetry":J
    iget-wide v6, v11, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventExpiry:J

    const-wide/16 v18, 0x3e8

    mul-long v6, v6, v18

    add-long/2addr v14, v6

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sub-long/2addr v14, v6

    .line 1147
    .local v14, "remainBadEventTimer":J
    cmp-long v6, v14, v9

    if-lez v6, :cond_4

    .line 1148
    const-string/jumbo v6, "publish: restart BadEventTimer"

    invoke-static {v5, v2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1149
    invoke-direct {v0, v14, v15, v12, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->startBadEventTimer(JZI)V

    goto :goto_1

    .line 1144
    .end local v14    # "remainBadEventTimer":J
    .end local v16    # "throttleRetry":J
    .restart local v7    # "throttleRetry":J
    :cond_3
    move-wide/from16 v16, v7

    .line 1153
    .end local v7    # "throttleRetry":J
    .restart local v16    # "throttleRetry":J
    :cond_4
    :goto_1
    iget-object v6, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v6, v6, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mTdelayPulish:J

    invoke-interface {v3, v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isTdelay(J)J

    move-result-wide v6

    .line 1154
    .local v6, "retry":J
    cmp-long v9, v6, v9

    if-eqz v9, :cond_5

    .line 1155
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "publish: retry after "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, "ms"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v2, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1156
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v8, 0xf

    invoke-virtual {v0, v8, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v0, v5, v6, v7}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1157
    return-void

    .line 1160
    :cond_5
    const/4 v5, 0x0

    .line 1161
    .local v5, "extendedPulishTimerCond":Z
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getPolicyType()Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    move-result-object v8

    const/4 v9, 0x2

    new-array v9, v9, [Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    sget-object v10, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v10, v9, v12

    sget-object v10, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->VZW_UP:Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;

    aput-object v10, v9, v13

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;->isOneOf([Lcom/sec/internal/ims/settings/RcsPolicySettings$RcsPolicyType;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 1162
    iget-object v8, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 1163
    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v8, v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v8}, Lcom/sec/ims/presence/PresenceInfo;->getServiceList()Ljava/util/List;

    move-result-object v8

    invoke-static {v2, v8}, Lcom/sec/internal/ims/rcs/util/RcsUtils;->isExtendedPublishTimerCond(ILjava/util/List;)Z

    move-result v5

    .line 1166
    :cond_6
    if-eqz v5, :cond_7

    .line 1167
    iget-object v8, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v8, v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v8, v13}, Lcom/sec/ims/presence/PresenceInfo;->setExtendedTimerFlag(Z)V

    .line 1168
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getMinExpires()J

    move-result-wide v8

    iget-object v10, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v10, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimerExtended:J

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Lcom/sec/ims/presence/PresenceInfo;->setExpireTime(J)V

    .line 1169
    invoke-virtual {v1, v13}, Lcom/sec/ims/presence/PresenceInfo;->setExtendedTimerFlag(Z)V

    goto :goto_2

    .line 1171
    :cond_7
    iget-object v8, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v8, v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v8, v12}, Lcom/sec/ims/presence/PresenceInfo;->setExtendedTimerFlag(Z)V

    .line 1172
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/presence/PresenceInfo;->getMinExpires()J

    move-result-wide v8

    iget-object v10, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v10, v10, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Lcom/sec/ims/presence/PresenceInfo;->setExpireTime(J)V

    .line 1173
    invoke-virtual {v1, v12}, Lcom/sec/ims/presence/PresenceInfo;->setExtendedTimerFlag(Z)V

    .line 1176
    :goto_2
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/presence/PresenceModule;->acquireWakeLock()V

    .line 1179
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/presence/PresenceModule;->setServiceVersion()V

    .line 1180
    iget-object v8, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/16 v9, 0x10

    invoke-virtual {v0, v9, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v9

    invoke-interface {v8, v1, v9, v2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->publish(Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;I)V

    .line 1182
    iget-object v8, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v8, v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mFirstPublish:Z

    if-ne v8, v13, :cond_8

    .line 1183
    iget-object v8, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-boolean v12, v8, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mFirstPublish:Z

    .line 1185
    :cond_8
    iget-object v8, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v9, "Publish - sent"

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 1186
    const v8, 0x12090001

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ",PUB-SENT"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1187
    return-void

    .line 1112
    .end local v4    # "current":Ljava/util/Date;
    .end local v5    # "extendedPulishTimerCond":Z
    .end local v6    # "retry":J
    .end local v16    # "throttleRetry":J
    :cond_9
    :goto_3
    const-string/jumbo v4, "publish: not ready to publish"

    invoke-static {v5, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1113
    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    if-eqz v4, :cond_a

    .line 1114
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->stopRetryPublishTimer(I)V

    .line 1116
    :cond_a
    return-void
.end method

.method public putPermanentPresenceState(Lcom/sec/ims/presence/PresenceInfo;)V
    .locals 4
    .param p1, "info"    # Lcom/sec/ims/presence/PresenceInfo;

    .line 1273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "putPermanentPresenceState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1275
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 1276
    .local v0, "own":Lcom/sec/ims/options/Capabilities;
    if-eqz v0, :cond_0

    .line 1277
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTupleList(J)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, p1, v3}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->putPermanentPresenceState(Ljava/util/List;Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;)V

    .line 1280
    :cond_0
    return-void
.end method

.method public readConfig(I)V
    .locals 18
    .param p1, "phoneId"    # I

    .line 2294
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    .line 2295
    .local v2, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const-string v3, "PresenceModule"

    if-nez v2, :cond_0

    .line 2296
    const-string/jumbo v4, "readConfig: registrationManager is null"

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2297
    return-void

    .line 2301
    :cond_0
    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-eqz v4, :cond_1

    .line 2302
    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v4, v4, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .local v4, "profile":Lcom/sec/ims/settings/ImsProfile;
    goto :goto_0

    .line 2304
    .end local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    sget-object v4, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->RCS:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-virtual {v2, v1, v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 2308
    .restart local v4    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :goto_0
    if-eqz v4, :cond_d

    const-string/jumbo v5, "presence"

    invoke-virtual {v4, v5}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_4

    .line 2313
    :cond_2
    iget-object v5, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 2315
    .local v5, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    iget-object v6, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    invoke-static {v6, v1, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRcsProfile:Ljava/lang/String;

    .line 2316
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "readConfig: mRcsProfile: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRcsProfile:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v1, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2324
    iget-object v6, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    .line 2325
    const-string/jumbo v7, "root/application/*"

    invoke-static {v6, v7, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getConfigData(Landroid/content/Context;Ljava/lang/String;I)Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    move-result-object v6

    .line 2327
    .local v6, "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    if-nez v6, :cond_3

    .line 2328
    const-string/jumbo v7, "readConfig: configData is not found"

    invoke-static {v3, v1, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2329
    return-void

    .line 2332
    :cond_3
    nop

    .line 2333
    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    .line 2332
    const-string/jumbo v9, "presencePrfl"

    invoke-virtual {v6, v9, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    iput-boolean v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mHasSocialPresenceSupport:Z

    .line 2335
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPublishTimer()I

    move-result v8

    int-to-long v8, v8

    iput-wide v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    .line 2336
    iget-wide v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    const-wide/16 v12, 0x4b0

    if-gtz v8, :cond_4

    .line 2337
    nop

    .line 2338
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 2337
    const-string v9, "PublishTimer"

    invoke-virtual {v6, v9, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    iput-wide v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    .line 2341
    :cond_4
    nop

    .line 2342
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 2341
    const-string/jumbo v9, "source-throttlepublish"

    invoke-virtual {v6, v9, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    .line 2343
    iget-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottleSubscribe:J

    .line 2345
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getSubscribeMaxEntry()I

    move-result v8

    const/16 v14, 0x64

    const-string v15, "max-number-ofsubscriptions-inpresence-list"

    if-nez v8, :cond_5

    .line 2346
    nop

    .line 2347
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 2346
    invoke-virtual {v6, v15, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iput v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    .line 2350
    iget-object v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v8

    if-eqz v8, :cond_6

    iget v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    const/16 v10, 0x96

    if-le v8, v10, :cond_6

    .line 2351
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "readConfig: mMaxUri "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " is too large, changed to "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v1, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2353
    iput v10, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    goto :goto_1

    .line 2356
    :cond_5
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getSubscribeMaxEntry()I

    move-result v8

    iput v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    .line 2359
    :cond_6
    :goto_1
    const-string v8, ""

    const-string v10, "RLS-URI"

    invoke-virtual {v6, v10, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 2361
    .local v10, "uri":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_7

    .line 2362
    invoke-static {v10}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    iput-object v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRlsUri:Lcom/sec/ims/util/ImsUri;

    .line 2365
    :cond_7
    const-string v11, "UserName"

    invoke-virtual {v6, v11, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUserName:Ljava/lang/String;

    .line 2366
    const-string v11, "UserPwd"

    invoke-virtual {v6, v11, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUserPwd:Ljava/lang/String;

    .line 2367
    const-string/jumbo v11, "xcaprooturi"

    invoke-virtual {v6, v11, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mXcapRootUri:Ljava/lang/String;

    .line 2368
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    const-string v11, "defaultdisc"

    invoke-virtual {v6, v11, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readBool(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    iput-boolean v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUsePresence:Z

    .line 2369
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "readConfig: mUserName="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUserName:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", mUserPwd="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUserPwd:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", mXcapRootUri="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mXcapRootUri:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", mUsePresence="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUsePresence:Z

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v1, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2373
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->isAnonymousFetch()Z

    move-result v8

    iput-boolean v8, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mAnonymousFetch:Z

    .line 2375
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getBadEventExpiry()I

    move-result v8

    const v11, 0x3f480

    if-ne v8, v11, :cond_8

    .line 2377
    const-wide/32 v16, 0x3f480

    .line 2378
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 2377
    const-string v11, "nonRCScapInfoExpiry"

    invoke-virtual {v6, v11, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v8

    move-object/from16 v16, v15

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventExpiry:J

    goto :goto_2

    .line 2380
    :cond_8
    move-object/from16 v16, v15

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getBadEventExpiry()I

    move-result v8

    int-to-long v14, v8

    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventExpiry:J

    .line 2383
    :goto_2
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPublishErrRetryTimer()I

    move-result v8

    int-to-long v14, v8

    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    .line 2385
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 2386
    .local v8, "context":Landroid/content/Context;
    const/4 v14, 0x5

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string/jumbo v15, "t_delay"

    invoke-static {v8, v15, v14, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    int-to-long v14, v14

    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mTdelayPulish:J

    .line 2388
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getExtendedPublishTimer()I

    move-result v14

    int-to-long v14, v14

    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimerExtended:J

    .line 2390
    iput-boolean v7, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUseSipUri:Z

    .line 2392
    iget-object v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v15, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v15, :cond_b

    .line 2393
    nop

    .line 2394
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 2393
    const-string v13, "omadm/./3GPP_IMS/PUBLISH_TIMER"

    invoke-static {v8, v13, v12, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readLong(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;I)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    iput-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    .line 2395
    const-wide/32 v12, 0x15180

    .line 2396
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 2395
    const-string v13, "omadm/./3GPP_IMS/PUBLISH_TIMER_EXTEND"

    invoke-static {v8, v13, v12, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readLong(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;I)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    iput-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimerExtended:J

    .line 2397
    const-wide/16 v12, 0x5460

    .line 2398
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 2397
    const-string v13, "omadm/./3GPP_IMS/PUBLISH_ERR_RETRY_TIMER"

    invoke-static {v8, v13, v12, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readLong(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;I)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    iput-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    .line 2399
    iget-object v12, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    const-wide/16 v13, 0x3c

    .line 2400
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 2399
    const-string v14, "omadm/./3GPP_IMS/SRC_THROTTLE_PUBLISH"

    invoke-static {v12, v14, v13, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readLong(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;I)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    iput-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    .line 2401
    iget-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    iput-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottleSubscribe:J

    .line 2402
    nop

    .line 2403
    const/16 v11, 0x64

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 2402
    const-string v12, "omadm/./3GPP_IMS/SUBSCRIBE_MAX_ENTRY"

    invoke-static {v8, v12, v11, v1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iput v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    .line 2404
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "readConfig: mSourceThrottlePublishFromDM: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, " mSourceThrottleSubscribeFromDM: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottleSubscribe:J

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, " mMaxUriFromDM: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v1, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2408
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v11

    .line 2409
    .local v11, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    nop

    .line 2410
    if-eqz v11, :cond_9

    invoke-interface {v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isLocalConfigUsed()Z

    move-result v12

    if-eqz v12, :cond_9

    const/4 v12, 0x1

    goto :goto_3

    :cond_9
    move v12, v7

    :goto_3
    iput-boolean v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mIsLocalConfigUsed:Z

    .line 2411
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "readConfig: mIsLocalConfigUsed: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v13, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mIsLocalConfigUsed:Z

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v3, v1, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2413
    iget-boolean v12, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mIsLocalConfigUsed:Z

    if-nez v12, :cond_b

    .line 2414
    nop

    .line 2415
    const-wide/16 v12, 0x0

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    .line 2414
    invoke-virtual {v6, v9, v14}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readLong(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    .line 2416
    .local v14, "sourceThrottlePublish":J
    cmp-long v9, v14, v12

    if-lez v9, :cond_a

    .line 2417
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "readConfig: change mSourceThrottlePublish to "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2418
    iput-wide v14, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    .line 2420
    :cond_a
    nop

    .line 2421
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 2420
    move-object/from16 v9, v16

    invoke-virtual {v6, v9, v7}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 2422
    .local v7, "maxUri":I
    if-lez v7, :cond_b

    .line 2423
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "readConfig: change mMaxUri to "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2424
    iput v7, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    .line 2433
    .end local v7    # "maxUri":I
    .end local v11    # "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .end local v14    # "sourceThrottlePublish":J
    :cond_b
    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    iput-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishTimer:J

    .line 2434
    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishTimer:J

    const-wide/16 v13, 0x0

    cmp-long v7, v11, v13

    if-nez v7, :cond_c

    .line 2435
    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPublishExpiry()I

    move-result v7

    int-to-long v11, v7

    iput-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishTimer:J

    .line 2438
    :cond_c
    iget-object v7, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishTimer:J

    invoke-virtual {v7, v11, v12}, Lcom/sec/ims/presence/PresenceInfo;->setExpireTime(J)V

    .line 2440
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "readConfig: PublishTimer "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", RetryPublishTimer "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishTimer:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", ThrottlePublish "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", ThrottleSubscribe "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottleSubscribe:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", max-number-ofsubscriptions-inpresence-list "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", AnnonymousFetch "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v9, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mAnonymousFetch:Z

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", badEventExpiry "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventExpiry:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", RlsUri "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRlsUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ", publishErrRetry "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", mTdelayPulish "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mTdelayPulish:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", publishTimerExtended "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimerExtended:J

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", useSipUri "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v9, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUseSipUri:Z

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2453
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimer:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishTimer:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottlePublish:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottleSubscribe:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v9, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mAnonymousFetch:Z

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBadEventExpiry:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v9, 0x12090006

    invoke-static {v9, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2460
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRlsUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mTdelayPulish:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishTimerExtended:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, v5, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUseSipUri:Z

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2465
    return-void

    .line 2309
    .end local v5    # "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    .end local v6    # "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v8    # "context":Landroid/content/Context;
    .end local v10    # "uri":Ljava/lang/String;
    :cond_d
    :goto_4
    const-string/jumbo v5, "readConfig: profile is null"

    invoke-static {v3, v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 2310
    return-void
.end method

.method public registerCapabilityEventListner(Lcom/sec/internal/ims/options/ICapabilityEventListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/internal/ims/options/ICapabilityEventListener;

    .line 768
    iput-object p1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mListener:Lcom/sec/internal/ims/options/ICapabilityEventListener;

    .line 769
    return-void
.end method

.method public registerService(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3
    .param p1, "serviceId"    # Ljava/lang/String;
    .param p2, "version"    # Ljava/lang/String;
    .param p3, "phoneId"    # I

    .line 3087
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "registerService: ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3088
    const/4 v0, 0x0

    check-cast v0, [Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTuple(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v0

    .line 3089
    .local v0, "tuple":Lcom/sec/ims/presence/ServiceTuple;
    if-eqz v0, :cond_1

    .line 3090
    const-string v1, "PresenceModule"

    const-string/jumbo v2, "registerService: valid service tuple"

    invoke-static {v1, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3091
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    if-nez v1, :cond_0

    .line 3092
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mServiceTupleList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3094
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    monitor-enter v1

    .line 3095
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v2, v0}, Lcom/sec/ims/presence/PresenceInfo;->addService(Lcom/sec/ims/presence/ServiceTuple;)V

    .line 3096
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3097
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xf

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 3098
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 3096
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    .line 3101
    :cond_1
    const-string v1, "PresenceModule"

    const-string v2, "advertise: not a valid service tuple, do nothing.."

    invoke-static {v1, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 3103
    :goto_0
    return-void
.end method

.method public removeContactFromSpecificList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;)V
    .locals 4
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 1261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeContactFromSpecificList: ListType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1262
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-nez v0, :cond_0

    .line 1263
    const-string/jumbo v0, "removeContactFromSpecificList: mUriGenerator is null"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1264
    return-void

    .line 1266
    :cond_0
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object p2

    .line 1268
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    const/16 v1, 0x1a

    .line 1269
    invoke-virtual {p1}, Lcom/sec/ims/presence/Constants$ListType;->ordinal()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1268
    invoke-interface {v0, p2, p1, v1}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->deleteContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    .line 1270
    return-void
.end method

.method public removePresenceCache(Ljava/util/List;I)V
    .locals 1
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;I)V"
        }
    .end annotation

    .line 3273
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPresenceCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->remove(Ljava/util/List;)V

    .line 3274
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->removeSubscription(Ljava/util/List;)V

    .line 3275
    return-void
.end method

.method public requestCapabilityExchange(Ljava/util/List;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)I
    .locals 5
    .param p2, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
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

    .line 775
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestCapabilityExchange: list requestType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 777
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 778
    const-string v0, "PresenceModule"

    const-string/jumbo v2, "requestCapabilityExchagne: PUBLISH is not completed. bail."

    invoke-static {v0, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 779
    return v1

    .line 781
    :cond_0
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->checkModuleReady(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 782
    return v1

    .line 785
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    monitor-enter v0

    .line 786
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 787
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMaxUri:I

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v2, v3

    .line 788
    .local v2, "requested":I
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    invoke-interface {p1, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 789
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 791
    .end local v2    # "requested":I
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 792
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    .line 793
    .restart local v2    # "requested":I
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 795
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriToSubscribe:Ljava/util/List;

    invoke-direct {p0, v3, p3}, Lcom/sec/internal/ims/presence/PresenceModule;->loadPresenceStorage(Ljava/util/List;I)V

    .line 796
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 797
    invoke-direct {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->acquireWakeLock()V

    .line 798
    const/16 v0, 0x14

    invoke-virtual {p0, v0, p3, v1, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 800
    return v2

    .line 796
    .end local v2    # "requested":I
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public requestCapabilityExchange(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZJILjava/lang/String;)Z
    .locals 4
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "callback"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;
    .param p3, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p4, "isAlwaysForce"    # Z
    .param p5, "myFeatures"    # J
    .param p7, "phoneId"    # I
    .param p8, "extFeature"    # Ljava/lang/String;

    .line 807
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestCapabilityExchange: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p7, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 808
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestCapabilityExchange: requestType "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", isAlwaysForce: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, p7, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 811
    invoke-virtual {p0, p7}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 812
    const-string/jumbo v0, "requestCapabilityExchagne: PUBLISH is not completed. bail."

    invoke-static {v1, p7, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 813
    return v2

    .line 816
    :cond_0
    const/4 v0, 0x0

    .line 817
    .local v0, "isKoreaRcsOperator":Z
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p7}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 818
    const/4 v0, 0x1

    .line 822
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, p7}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRlsUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 823
    invoke-virtual {v3, p7}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v3, v3, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRlsUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getScheme()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    if-nez v0, :cond_2

    .line 826
    const-string/jumbo v3, "requestCapabilityExchange: adding uri to RCS list"

    invoke-static {v1, p7, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 827
    sget-object v1, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    const/16 v3, 0x16

    .line 828
    invoke-virtual {p0, v3, p7, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 827
    invoke-virtual {p0, v1, p1, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->addContactToSpecificList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;Landroid/os/Message;)V

    goto :goto_0

    .line 835
    :cond_2
    const/16 v1, 0x13

    new-instance v2, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;

    invoke-direct {v2, p1, p3, p4, p7}, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;-><init>(Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;ZI)V

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 839
    :goto_0
    if-eqz p2, :cond_3

    .line 841
    const/4 v1, 0x0

    invoke-interface {p2, v1}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$ICapabilityExchangeCallback;->onComplete(Lcom/sec/ims/options/Capabilities;)V

    .line 843
    :cond_3
    const/4 v1, 0x1

    return v1
.end method

.method public reset(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 3265
    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->savePublishTimestamp(JI)V

    .line 3266
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->stopPublishTimer(I)V

    .line 3267
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->stopBadEventTimer(I)V

    .line 3268
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->stopSubscribeRetryTimer(I)V

    .line 3269
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->resetPublishEtag(I)V

    .line 3270
    return-void
.end method

.method public respondToInvitation(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$InvitationResponse;)V
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "response"    # Lcom/sec/ims/presence/Constants$InvitationResponse;

    .line 1326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "respondToInvitation: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " response "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1330
    sget-object v0, Lcom/sec/ims/presence/Constants$InvitationResponse;->ACCEPT:Lcom/sec/ims/presence/Constants$InvitationResponse;

    if-ne p2, v0, :cond_0

    .line 1331
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .local v0, "listType":Lcom/sec/ims/presence/Constants$ListType;
    goto :goto_0

    .line 1332
    .end local v0    # "listType":Lcom/sec/ims/presence/Constants$ListType;
    :cond_0
    sget-object v0, Lcom/sec/ims/presence/Constants$InvitationResponse;->BLOCK:Lcom/sec/ims/presence/Constants$InvitationResponse;

    if-ne p2, v0, :cond_1

    .line 1333
    sget-object v0, Lcom/sec/ims/presence/Constants$ListType;->RCS_BLOCKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 1339
    .restart local v0    # "listType":Lcom/sec/ims/presence/Constants$ListType;
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    const/4 v2, 0x0

    invoke-interface {v1, p1, v0, v2}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->addContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    .line 1340
    return-void

    .line 1336
    .end local v0    # "listType":Lcom/sec/ims/presence/Constants$ListType;
    :cond_1
    return-void
.end method

.method public revoke(Lcom/sec/ims/util/ImsUri;)V
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 1296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "revoke: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1298
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object p1

    .line 1300
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    sget-object v1, Lcom/sec/ims/presence/Constants$ListType;->RCS_REVOKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 1301
    const/16 v2, 0x17

    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 1300
    invoke-interface {v0, p1, v1, v2}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->addContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    .line 1305
    return-void
.end method

.method public setOwnCapabilities(JI)V
    .locals 16
    .param p1, "features"    # J
    .param p3, "phoneId"    # I

    .line 685
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move/from16 v3, p3

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v4

    if-nez v4, :cond_0

    .line 686
    return-void

    .line 689
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "setOwnCapabilities: features "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p2}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "PresenceModule"

    invoke-static {v5, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 690
    iget-object v4, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "OwnCapabilities - set, features = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 691
    const/high16 v4, 0x12090000

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",SET:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 693
    new-instance v4, Lcom/sec/ims/presence/PresenceInfo;

    invoke-direct {v4, v3}, Lcom/sec/ims/presence/PresenceInfo;-><init>(I)V

    .line 695
    .local v4, "newPresenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    .line 696
    .local v6, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-eqz v6, :cond_1

    .line 697
    invoke-interface {v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->changeServiceDescription()V

    .line 700
    :cond_1
    iget-object v7, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v7, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 702
    .local v7, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    invoke-static/range {p1 .. p2}, Lcom/sec/ims/presence/ServiceTuple;->getServiceTupleList(J)Ljava/util/List;

    move-result-object v8

    .line 703
    .local v8, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/ServiceTuple;>;"
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/ims/presence/ServiceTuple;

    .line 704
    .local v10, "s":Lcom/sec/ims/presence/ServiceTuple;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "setOwnCapabilities: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v5, v3, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 705
    iget-object v11, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    iget-object v12, v10, Lcom/sec/ims/presence/ServiceTuple;->serviceId:Ljava/lang/String;

    invoke-virtual {v11, v12}, Lcom/sec/ims/presence/PresenceInfo;->getServiceTuple(Ljava/lang/String;)Lcom/sec/ims/presence/ServiceTuple;

    move-result-object v11

    .line 708
    .local v11, "tuple":Lcom/sec/ims/presence/ServiceTuple;
    if-eqz v11, :cond_2

    .line 709
    iget-object v12, v11, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    iput-object v12, v10, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    goto :goto_2

    .line 711
    :cond_2
    iget-object v12, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v12}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v12

    if-eqz v12, :cond_4

    .line 712
    iget-wide v13, v10, Lcom/sec/ims/presence/ServiceTuple;->feature:J

    invoke-direct {v0, v13, v14, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->loadRandomTupleId(JI)Ljava/lang/String;

    move-result-object v13

    .line 713
    .local v13, "savedId":Ljava/lang/String;
    if-eqz v13, :cond_3

    .line 714
    iput-object v13, v10, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    goto :goto_1

    .line 716
    :cond_3
    const/16 v12, 0xa

    const/4 v14, 0x5

    invoke-static {v14, v12}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v10, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    .line 717
    iget-wide v14, v10, Lcom/sec/ims/presence/ServiceTuple;->feature:J

    iget-object v12, v10, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    invoke-direct {v0, v14, v15, v12, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->saveRandomTupleId(JLjava/lang/String;I)V

    .line 719
    .end local v13    # "savedId":Ljava/lang/String;
    :goto_1
    goto :goto_2

    .line 720
    :cond_4
    const/16 v12, 0xa

    const/4 v14, 0x5

    invoke-static {v14, v12}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateString(II)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v10, Lcom/sec/ims/presence/ServiceTuple;->tupleId:Ljava/lang/String;

    .line 723
    .end local v10    # "s":Lcom/sec/ims/presence/ServiceTuple;
    .end local v11    # "tuple":Lcom/sec/ims/presence/ServiceTuple;
    :goto_2
    goto :goto_0

    .line 725
    :cond_5
    invoke-virtual {v4, v3}, Lcom/sec/ims/presence/PresenceInfo;->setPhoneId(I)V

    .line 726
    invoke-virtual {v4, v8}, Lcom/sec/ims/presence/PresenceInfo;->addService(Ljava/util/List;)V

    .line 727
    iput-object v4, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    .line 729
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->buildPresenceInfoForThirdParty(I)V

    .line 731
    iget-object v9, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-nez v9, :cond_6

    .line 732
    return-void

    .line 735
    :cond_6
    iget-object v9, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v9

    const/4 v10, 0x0

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v9}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    .line 737
    .local v9, "impu":Lcom/sec/ims/util/ImsUri;
    iget-object v10, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/ims/presence/PresenceInfo;->setUri(Ljava/lang/String;)V

    .line 738
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "setOwnCapabilities: uri"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnPresenceInfo:Lcom/sec/ims/presence/PresenceInfo;

    invoke-virtual {v11}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v3, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 740
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->getParalysed(I)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 741
    const-string/jumbo v10, "setOwnCapabilities: paralysed"

    invoke-static {v5, v3, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 742
    return-void

    .line 745
    :cond_7
    iget-object v10, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    if-eqz v10, :cond_9

    .line 746
    iget-boolean v10, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->ongoingPublishErrRetry:Z

    if-nez v10, :cond_8

    .line 747
    const-string/jumbo v10, "setOwnCapabilities: retry timer is running"

    invoke-static {v5, v3, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 748
    return-void

    .line 750
    :cond_8
    iget-object v10, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v10}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/ims/settings/ImsProfile;->getPublishErrRetryTimer()I

    move-result v10

    int-to-long v10, v10

    iput-wide v10, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    .line 751
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "initialize PublishErrRetry: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v11, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishErrRetry:J

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v3, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 755
    :cond_9
    iget-object v5, v7, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/16 v11, 0xf

    if-ne v5, v10, :cond_a

    .line 756
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v11, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v10, 0x1f4

    invoke-virtual {v0, v5, v10, v11}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_3

    .line 758
    :cond_a
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v11, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 760
    :goto_3
    return-void
.end method

.method public setParalysed(ZI)V
    .locals 2
    .param p1, "mode"    # Z
    .param p2, "phoneId"    # I

    .line 1343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mParalysed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1344
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iput-boolean p1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mParalysed:Z

    .line 1345
    return-void
.end method

.method public setParentModule(Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 1
    .param p1, "parent"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 650
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mCapabilityDiscovery:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 651
    return-void
.end method

.method public start()V
    .locals 3

    .line 415
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 417
    const-string v0, "PresenceModule"

    const-string/jumbo v1, "start:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/ContactCache;->registerListener(Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;)V

    .line 421
    const/4 v0, 0x0

    .local v0, "phoneId":I
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPhoneCount:I

    if-ge v0, v1, :cond_0

    .line 422
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const/4 v2, 0x0

    iput v2, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mPublishNotProvisionedCount:I

    .line 421
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 424
    .end local v0    # "phoneId":I
    :cond_0
    return-void
.end method

.method public stop()V
    .locals 5

    .line 428
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 429
    const-string v0, "PresenceModule"

    const-string/jumbo v1, "stop:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    const/4 v0, 0x0

    .local v0, "phoneId":I
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPhoneCount:I

    if-ge v0, v1, :cond_1

    .line 432
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    .line 433
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const-wide/16 v3, 0x0

    iput-wide v3, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    .line 434
    invoke-direct {p0, v3, v4, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->savePublishTimestamp(JI)V

    .line 435
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->stopPublishTimer(I)V

    .line 437
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->stopSubscribeRetryTimer(I)V

    .line 438
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->resetPublishErrorHandling(I)V

    .line 439
    invoke-virtual {p0, v2, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->setParalysed(ZI)V

    .line 441
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-eqz v1, :cond_0

    .line 442
    const/16 v1, 0x1c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessage(Landroid/os/Message;)Z

    .line 431
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 446
    .end local v0    # "phoneId":I
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    if-eqz v0, :cond_2

    .line 447
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContactListener:Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/ContactCache;->unregisterListener(Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;)V

    .line 449
    :cond_2
    return-void
.end method

.method public stopRetryPublishTimer(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1977
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v0, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    const-string v1, "PresenceModule"

    if-nez v0, :cond_0

    .line 1978
    const-string/jumbo v0, "stopRetryPublishTimer: mRetryPublishIntent is null."

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1979
    return-void

    .line 1981
    :cond_0
    const-string/jumbo v0, "stopRetryPublishTimer"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1983
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 1984
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRetryPublishIntent:Landroid/app/PendingIntent;

    .line 1985
    return-void
.end method

.method public subscribe(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;Z)V
    .locals 5
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "isAnonymousFetch"    # Z

    .line 1068
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 1069
    .local v0, "phoneId":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1073
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subscribe: uri "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1074
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "subscribe: listType "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1075
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/16 v2, 0xe

    .line 1076
    invoke-virtual {p1}, Lcom/sec/ims/presence/Constants$ListType;->ordinal()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 1075
    invoke-interface {v1, p1, p2, p3, v2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->subscribe(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;)V

    .line 1077
    return-void

    .line 1070
    :cond_1
    :goto_0
    return-void
.end method

.method public subscribe(Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;Z)V
    .locals 13
    .param p1, "request"    # Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;
    .param p2, "isAnonymousFetch"    # Z

    .line 949
    iget v6, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->phoneId:I

    .line 950
    .local v6, "phoneId":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "subscribe: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->uri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v6, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subscribe: request type "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v6, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 953
    invoke-direct {p0, v6}, Lcom/sec/internal/ims/presence/PresenceModule;->checkModuleReady(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 954
    return-void

    .line 957
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->uri:Lcom/sec/ims/util/ImsUri;

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2, v6}, Lcom/sec/internal/ims/presence/PresenceModule;->getSubscription(Lcom/sec/ims/util/ImsUri;ZI)Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    move-result-object v0

    .line 958
    .local v0, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    if-nez v0, :cond_1

    .line 959
    new-instance v2, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    invoke-direct {v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;-><init>()V

    move-object v0, v2

    .line 960
    iget-object v2, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->uri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->addUri(Lcom/sec/ims/util/ImsUri;)V

    .line 961
    iget-object v2, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setRequestType(Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;)V

    .line 962
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setPhoneid(I)V

    .line 963
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v7, v0

    goto :goto_2

    .line 965
    :cond_1
    iget-object v3, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    sget-object v4, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_NONE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    const/4 v5, 0x0

    if-eq v3, v4, :cond_3

    iget-object v3, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    sget-object v4, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_LAZY:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v3, v4, :cond_2

    goto :goto_0

    :cond_2
    move v11, v5

    goto :goto_1

    :cond_3
    :goto_0
    move v11, v2

    .line 967
    .local v11, "isAvailFetch":Z
    :goto_1
    invoke-static {v6}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    .line 968
    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-wide v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mSourceThrottleSubscribe:J

    const-wide/16 v8, 0x3e8

    mul-long v9, v2, v8

    iget-boolean v12, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->isAlwaysForce:Z

    .line 967
    move-object v8, v0

    invoke-interface/range {v7 .. v12}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isSubscribeThrottled(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;JZZ)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 970
    const-string/jumbo v2, "subscribe: single fetch has been already sent"

    invoke-static {v1, v6, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 971
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "subscribe: throttled uri "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->uri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v6, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 972
    return-void

    .line 974
    :cond_4
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 975
    invoke-virtual {v0}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateTimestamp()V

    .line 976
    iget-object v2, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setRequestType(Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;)V

    move-object v7, v0

    .line 979
    .end local v0    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .end local v11    # "isAvailFetch":Z
    .local v7, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :goto_2
    invoke-static {v6}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    invoke-interface {v0, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->calSubscribeDelayTime(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;)J

    move-result-wide v8

    .line 980
    .local v8, "delay":J
    const-wide/16 v2, 0x0

    cmp-long v0, v8, v2

    if-lez v0, :cond_5

    .line 981
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subscribe: delayed for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v6, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 982
    const/4 v0, 0x5

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->updateState(I)V

    .line 983
    const/16 v0, 0x13

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, v8, v9}, Lcom/sec/internal/ims/presence/PresenceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 984
    return-void

    .line 987
    :cond_5
    iget-object v0, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->type:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    sget-object v1, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_LAZY:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v0, v1, :cond_6

    .line 988
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mLazySubscriptionQueue:Ljava/util/Queue;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v2, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->uri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 991
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    iget-object v1, p1, Lcom/sec/internal/ims/presence/PresenceModule$SubscriptionRequest;->uri:Lcom/sec/ims/util/ImsUri;

    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-boolean v2, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUseSipUri:Z

    invoke-direct {p0, v1, v2, v6}, Lcom/sec/internal/ims/presence/PresenceModule;->convertUriType(Lcom/sec/ims/util/ImsUri;ZI)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    const/16 v2, 0xd

    .line 992
    invoke-virtual {p0, v2, v7}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v7}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getSubscriptionId()Ljava/lang/String;

    move-result-object v4

    .line 991
    move v2, p2

    move v5, v6

    invoke-interface/range {v0 .. v5}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->subscribe(Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;Ljava/lang/String;I)V

    .line 993
    return-void
.end method

.method public subscribe(Ljava/util/List;ZLcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;I)V
    .locals 18
    .param p2, "isAnonymousFetch"    # Z
    .param p3, "type"    # Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;
    .param p4, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;Z",
            "Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;",
            "I)V"
        }
    .end annotation

    .line 997
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v12, p4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "subscribe: uri list "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PresenceModule"

    invoke-static {v4, v12, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 998
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "subscribe: request type "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v12, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1004
    sget-object v3, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v2, v3, :cond_0

    .line 1005
    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(I)V

    .line 1006
    invoke-direct {v0, v12}, Lcom/sec/internal/ims/presence/PresenceModule;->stopSubscribeRetryTimer(I)V

    .line 1009
    :cond_0
    invoke-direct {v0, v12}, Lcom/sec/internal/ims/presence/PresenceModule;->checkModuleReady(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1010
    return-void

    .line 1013
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v3, v12}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 1015
    .local v13, "presInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v3

    .line 1016
    .local v14, "urisToSubscribe":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v3

    .line 1017
    .local v15, "urisNotToSubscribe":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    .line 1018
    .local v5, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/presence/PresenceModule;->hasSubscription(Lcom/sec/ims/util/ImsUri;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1019
    const-string/jumbo v6, "subscribe: subscription has been already sent"

    invoke-static {v4, v12, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1020
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "subscribe: subscribed uri "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v12, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1021
    invoke-interface {v15, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1022
    goto :goto_0

    .line 1024
    :cond_2
    nop

    .line 1025
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    const-string v7, "list_sub_uri_translation"

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1026
    iget-boolean v6, v13, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mUseSipUri:Z

    invoke-direct {v0, v5, v6, v12}, Lcom/sec/internal/ims/presence/PresenceModule;->convertUriType(Lcom/sec/ims/util/ImsUri;ZI)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    goto :goto_1

    :cond_3
    move-object v6, v5

    .line 1024
    :goto_1
    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1027
    .end local v5    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 1029
    :cond_4
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_5

    .line 1030
    invoke-interface {v1, v15}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 1033
    :cond_5
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_6

    .line 1034
    const-string/jumbo v3, "subscribe: no URI to subscribe."

    invoke-static {v4, v12, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1035
    return-void

    .line 1038
    :cond_6
    new-instance v3, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;

    invoke-direct {v3}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;-><init>()V

    move-object v11, v3

    .line 1039
    .local v11, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    invoke-virtual {v11, v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->addUriAll(Ljava/util/List;)V

    .line 1040
    invoke-direct {v0, v12}, Lcom/sec/internal/ims/presence/PresenceModule;->getPollListSubExp(I)I

    move-result v3

    invoke-virtual {v11, v3}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setExpiry(I)V

    .line 1041
    invoke-virtual {v11, v2}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setRequestType(Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;)V

    .line 1042
    const/4 v3, 0x0

    invoke-virtual {v11, v3}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setSingleFetch(Z)V

    .line 1043
    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->setPhoneid(I)V

    .line 1045
    iget-object v3, v13, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_7

    .line 1046
    invoke-virtual {v11, v1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->addDropUriAll(Ljava/util/List;)V

    .line 1048
    :cond_7
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->clear()V

    .line 1050
    iget-object v3, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mSubscriptionList:Ljava/util/List;

    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1052
    iget-object v3, v13, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    if-eqz v3, :cond_8

    .line 1053
    iget-object v3, v13, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v16

    .line 1054
    .local v16, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v3, v0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    sget-object v5, Lcom/sec/ims/presence/Constants$SubscribeEventType;->PRESENCE_INFO:Lcom/sec/ims/presence/Constants$SubscribeEventType;

    const/16 v4, 0xd

    .line 1056
    invoke-virtual {v0, v4, v11}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v11}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getSubscriptionId()Ljava/lang/String;

    move-result-object v8

    .line 1057
    invoke-virtual/range {v16 .. v16}, Lcom/sec/ims/settings/ImsProfile;->isGzipEnabled()Z

    move-result v9

    invoke-virtual {v11}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getExpiry()I

    move-result v10

    .line 1054
    move-object v4, v14

    move/from16 v6, p2

    move-object/from16 v17, v11

    .end local v11    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .local v17, "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    move/from16 v11, p4

    invoke-interface/range {v3 .. v11}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->subscribeList(Ljava/util/List;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;Ljava/lang/String;ZII)V

    goto :goto_2

    .line 1052
    .end local v16    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v17    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .restart local v11    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :cond_8
    move-object/from16 v17, v11

    .line 1059
    .end local v11    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .restart local v17    # "s":Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    :goto_2
    return-void
.end method

.method public subscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;Z)V
    .locals 5
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p3, "isAnonymousFetch"    # Z

    .line 936
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 937
    .local v0, "phoneId":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 941
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subscribeList: ListType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 942
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/16 v2, 0xc

    .line 943
    invoke-virtual {p2}, Lcom/sec/ims/presence/Constants$SubscribeEventType;->ordinal()I

    move-result v3

    .line 944
    invoke-virtual {p1}, Lcom/sec/ims/presence/Constants$ListType;->ordinal()I

    move-result v4

    .line 943
    invoke-virtual {p0, v2, v3, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    .line 942
    invoke-interface {v1, p1, p2, p3, v2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->subscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V

    .line 945
    return-void

    .line 938
    :cond_1
    :goto_0
    return-void
.end method

.method public subscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;Z)V
    .locals 5
    .param p1, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;
    .param p2, "isAnonymousFetch"    # Z

    .line 923
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 924
    .local v0, "phoneId":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 928
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "subscribeList: eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 929
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    const/16 v2, 0xb

    .line 930
    invoke-virtual {p1}, Lcom/sec/ims/presence/Constants$SubscribeEventType;->ordinal()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    .line 929
    invoke-interface {v1, p1, p2, v2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->subscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V

    .line 931
    return-void

    .line 925
    :cond_1
    :goto_0
    return-void
.end method

.method public unblock(Lcom/sec/ims/util/ImsUri;)V
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 1317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "unblock: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1319
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object p1

    .line 1321
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mXdm:Lcom/sec/internal/ims/presence/IXdmStackInterface;

    sget-object v1, Lcom/sec/ims/presence/Constants$ListType;->RCS_BLOCKEDCONTACTS_LIST:Lcom/sec/ims/presence/Constants$ListType;

    .line 1322
    const/16 v2, 0x19

    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 1321
    invoke-interface {v0, p1, v1, v2}, Lcom/sec/internal/ims/presence/IXdmStackInterface;->deleteContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V

    .line 1323
    return-void
.end method

.method public unpublish(I)V
    .locals 9
    .param p1, "phoneId"    # I

    .line 1190
    const-string v0, "PresenceModule"

    const-string/jumbo v1, "unpublish: "

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1192
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->stopPublishTimer(I)V

    .line 1193
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->stopRetryPublishTimer(I)V

    .line 1194
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x1c

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/presence/PresenceModule;->removeMessages(ILjava/lang/Object;)V

    .line 1196
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    iget-object v1, v1, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mRegInfo:Lcom/sec/ims/ImsRegistration;

    .line 1197
    .local v1, "regInfo":Lcom/sec/ims/ImsRegistration;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mPresenceModuleInfo:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;

    .line 1199
    .local v2, "moduleInfo":Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;
    if-eqz v1, :cond_0

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->isRegProhibited(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1200
    iget-object v3, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    invoke-interface {v3, p1}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->unpublish(I)V

    .line 1203
    :cond_0
    iget-object v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_1

    .line 1204
    const-string/jumbo v3, "unpublish: remain etag for Kor"

    invoke-static {v0, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1205
    iget-wide v6, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    cmp-long v0, v6, v4

    if-lez v0, :cond_5

    .line 1206
    iget-wide v6, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    iput-wide v6, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    goto :goto_1

    .line 1208
    :cond_1
    iget-object v3, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v6, :cond_4

    .line 1209
    if-eqz v1, :cond_5

    .line 1210
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    .line 1211
    .local v3, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    .line 1212
    .local v6, "profile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->isPdnConnected(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 1213
    const-string/jumbo v7, "unpublish: PDN already disconnected"

    invoke-static {v0, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1214
    iget-wide v7, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    cmp-long v0, v7, v4

    if-lez v0, :cond_3

    .line 1215
    iget-wide v7, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mLastPublishTimestamp:J

    iput-wide v7, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mBackupPublishTimestamp:J

    goto :goto_0

    .line 1218
    :cond_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->resetPublishEtag(I)V

    .line 1220
    .end local v3    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    .end local v6    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_3
    :goto_0
    goto :goto_1

    .line 1222
    :cond_4
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->resetPublishEtag(I)V

    .line 1225
    :cond_5
    :goto_1
    iget-boolean v0, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    if-eqz v0, :cond_6

    .line 1226
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v3, "UnPublish"

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 1227
    const v0, 0x12090002

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",UNPUB"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1229
    :cond_6
    const/4 v0, 0x0

    iput-boolean v0, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mOwnInfoPublished:Z

    .line 1231
    iget-object v0, v2, Lcom/sec/internal/ims/presence/PresenceModule$PresenceModuleInfo;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1232
    invoke-direct {p0, v4, v5, p1}, Lcom/sec/internal/ims/presence/PresenceModule;->savePublishTimestamp(JI)V

    .line 1234
    :cond_7
    return-void
.end method

.method public unsubscribe(Lcom/sec/ims/util/ImsUri;I)V
    .locals 2
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "phoneId"    # I

    .line 1100
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1104
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "unsubscribe: uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PresenceModule"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 1105
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    invoke-interface {v0, p1, p2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->unsubscribe(Lcom/sec/ims/util/ImsUri;I)V

    .line 1106
    return-void

    .line 1101
    :cond_1
    :goto_0
    return-void
.end method

.method public unsubscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
    .locals 3
    .param p1, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p2, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 1090
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 1091
    .local v0, "phoneId":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1095
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unsubscribeList: ListType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1096
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->unsubscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V

    .line 1097
    return-void

    .line 1092
    :cond_1
    :goto_0
    return-void
.end method

.method public unsubscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
    .locals 3
    .param p1, "eventType"    # Lcom/sec/ims/presence/Constants$SubscribeEventType;

    .line 1080
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 1081
    .local v0, "phoneId":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/presence/PresenceModule;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/presence/PresenceModule;->isReadyToRequest(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1085
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unsubscribeList: eventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PresenceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1086
    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceModule;->mService:Lcom/sec/internal/ims/presence/IPresenceStackInterface;

    invoke-interface {v1, p1}, Lcom/sec/internal/ims/presence/IPresenceStackInterface;->unsubscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;)V

    .line 1087
    return-void

    .line 1082
    :cond_1
    :goto_0
    return-void
.end method
