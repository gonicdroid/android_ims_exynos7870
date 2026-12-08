.class public Lcom/sec/internal/ims/scab/CABServiceModule;
.super Landroid/os/Handler;
.source "CABServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;,
        Lcom/sec/internal/ims/scab/CABServiceModule$Operation;,
        Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;,
        Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;,
        Lcom/sec/internal/ims/scab/CABServiceModule$NotifyClient;
    }
.end annotation


# static fields
.field private static final BAN_KEY:Ljava/lang/String; = "ban_"

.field private static final CAB_PREFS:Ljava/lang/String; = "cab_preference"

.field private static final DOWNLOAD_FILE_NAME:Ljava/lang/String; = "address-book.xml"

.field private static final ETAG_KEY:Ljava/lang/String; = "etag"

.field private static final EVT_ADD_NEW_CONTACTS:I = 0x2

.field private static final EVT_ADD_NEW_CONTACTS_COMPLETE:I = 0x7

.field private static final EVT_CONTACT_DOWNLOAD_NOTIFY:I = 0xc

.field private static final EVT_DELETE_ALL_CONSUMER_CONTACTS:I = 0x12

.field private static final EVT_DELETE_ALL_CONSUMER_CONTACTS_COMPLETE:I = 0x13

.field private static final EVT_DELETE_CONTACTS:I = 0x4

.field private static final EVT_DELETE_CONTACTS_COMPLETE:I = 0x9

.field private static final EVT_DOWNLOAD_ADD_FROM_FAILED_HISTORY:I = 0x1e

.field private static final EVT_DOWNLOAD_BUSINESS_CONTACTS_COMPLETE:I = 0xa

.field private static final EVT_DOWNLOAD_CONSUMER_CONTACTS_COMPLETE:I = 0xb

.field private static final EVT_DOWNLOAD_CONTACTS:I = 0x5

.field private static final EVT_DOWNLOAD_FROM_FAILED_HISTORY:I = 0x20

.field private static final EVT_DOWNLOAD_MODIFY_FROM_FAILED_HISTORY:I = 0x1f

.field private static final EVT_FULL_UPLOAD_READ_DONE:I = 0x1

.field private static final EVT_GET_BAN:I = 0xd

.field private static final EVT_GET_BAN_DONE:I = 0xe

.field private static final EVT_MODIFY_CONTACTS:I = 0x3

.field private static final EVT_MODIFY_CONTACTS_COMPLETE:I = 0x8

.field private static final EVT_PRIMARY_ACCOUNT_CHECKING:I = 0x10

.field private static final EVT_PROCESS_CONSUMER_REQUESTS:I = 0x11

.field private static final EVT_READ_BUSINESS_CONTACTS_RESULT:I = 0x28

.field private static final EVT_RETRY_SYNC:I = 0xf

.field private static final EVT_UPLOAD_ALL_CONTACTS:I = 0x0

.field private static final EVT_UPLOAD_CONTACTS_COMPLETE:I = 0x6

.field private static final EVT_XMD_PUSH_NOTIFICATION_RECEVIED:I = 0x14

.field private static final JANSKY_SETUP_COMPLETE_KEY:Ljava/lang/String; = "jansky_setup"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PENDING_UPLOAD_KEY:Ljava/lang/String; = "pending_upload"

.field private static final UUID_KEY:Ljava/lang/String; = "uuid"


# instance fields
.field private mAccountEmail:Ljava/lang/String;

.field private mAccountEmailObserver:Landroid/database/ContentObserver;

.field private mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

.field private mCABDeleteReceiver:Landroid/content/BroadcastReceiver;

.field private mContactsDbReader:Lcom/sec/internal/ims/scab/CABContactsDbReader;

.field private mContext:Landroid/content/Context;

.field private mDeviceId:J

.field private mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

.field private mDownloadRetryCount:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/util/SparseIntArray;",
            ">;"
        }
    .end annotation
.end field

.field private mEtag:Ljava/lang/String;

.field private mImpu:Ljava/lang/String;

.field private mImsManager:Lcom/sec/ims/ImsManager;

.field private final mImsRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

.field private mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

.field private mJanskyLoginReceiver:Landroid/content/BroadcastReceiver;

.field private mJanskyReceiver:Landroid/content/BroadcastReceiver;

.field private mJanskySetupComplete:Z

.field private mMsisdnBanMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mNativeLine:Ljava/lang/String;

.field private mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

.field private mServiceEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mSetPrimarySwitchObserver:Landroid/database/ContentObserver;

.field private mUUID:Ljava/lang/String;

.field private mUnauthorizedBusinessRequestIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private mUnauthorizedConsumerRequestIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mUploadRetryCount:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/util/SparseIntArray;",
            ">;"
        }
    .end annotation
.end field

.field private mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    const-class v0, Lcom/sec/internal/ims/scab/CABServiceModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 134
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 115
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskySetupComplete:Z

    .line 116
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    .line 117
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUploadRetryCount:Landroid/util/SparseArray;

    .line 118
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDownloadRetryCount:Landroid/util/SparseArray;

    .line 119
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mMsisdnBanMap:Ljava/util/Map;

    .line 120
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedConsumerRequestIds:Ljava/util/Set;

    .line 121
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedBusinessRequestIds:Ljava/util/Map;

    .line 124
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 125
    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    .line 126
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    .line 127
    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmail:Ljava/lang/String;

    .line 128
    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    .line 129
    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImpu:Ljava/lang/String;

    .line 130
    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 131
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mServiceEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 174
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/scab/CABServiceModule$1;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImsRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

    .line 208
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/scab/CABServiceModule$2;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyLoginReceiver:Landroid/content/BroadcastReceiver;

    .line 234
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/scab/CABServiceModule$3;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyReceiver:Landroid/content/BroadcastReceiver;

    .line 274
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$4;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/scab/CABServiceModule$4;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mCABDeleteReceiver:Landroid/content/BroadcastReceiver;

    .line 346
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$5;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule$5;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mSetPrimarySwitchObserver:Landroid/database/ContentObserver;

    .line 354
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$6;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule$6;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmailObserver:Landroid/database/ContentObserver;

    .line 135
    iput-object p2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    .line 137
    new-instance v0, Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/CABXdmManager;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    .line 138
    new-instance v0, Lcom/sec/internal/ims/scab/CABContactsDbReader;

    invoke-direct {v0, p2}, Lcom/sec/internal/ims/scab/CABContactsDbReader;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContactsDbReader:Lcom/sec/internal/ims/scab/CABContactsDbReader;

    .line 139
    new-instance v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-direct {v0, p2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updatePendingRequestsToIncomplete()V

    .line 141
    new-instance v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    .line 143
    new-instance v0, Lcom/sec/ims/ImsManager;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2, v1}, Lcom/sec/ims/ImsManager;-><init>(Landroid/content/Context;Lcom/sec/ims/ImsManager$ConnectionListener;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImsManager:Lcom/sec/ims/ImsManager;

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImsManager:Lcom/sec/ims/ImsManager;

    invoke-virtual {v0}, Lcom/sec/ims/ImsManager;->connectService()V

    .line 145
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImsManager:Lcom/sec/ims/ImsManager;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImsRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

    invoke-virtual {v0, v1}, Lcom/sec/ims/ImsManager;->registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;)V

    .line 147
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->registerJanskyLoginIntentReceiver()V

    .line 148
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->registerAccountEmailObserver()V

    .line 149
    const-string v0, "jansky_setup"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskySetupComplete:Z

    .line 150
    iget-boolean v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskySetupComplete:Z

    if-eqz v0, :cond_0

    .line 151
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->setupConfiguration()V

    .line 153
    :cond_0
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 65
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/sec/internal/ims/scab/CABServiceModule;Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    .line 65
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    return-object p1
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 65
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImpu:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/scab/CABServiceModule;)J
    .locals 2
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    iget-wide v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    return-wide v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/scab/CABServiceModule;)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    return-object v0
.end method

.method static synthetic access$1302(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 65
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmail:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Ljava/util/List;

    .line 65
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->readUploadContacts(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 65
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/scab/CABServiceModule;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 65
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/scab/CABServiceModule;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getAssociatedIds()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/scab/CABServiceModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    iget-boolean v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskySetupComplete:Z

    return v0
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/scab/CABServiceModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Z

    .line 65
    iput-boolean p1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskySetupComplete:Z

    return p1
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/scab/CABServiceModule;ZLjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Z
    .param p2, "x2"    # Ljava/lang/String;

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveBoolean(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/scab/CABServiceModule;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->setupConfiguration()V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/scab/CABServiceModule;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->deregisterSetPrimarySwitchObserver()V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/scab/CABServiceModule;)Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    return-object v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/scab/CABServiceModule;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->clearSharedPref()V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/scab/CABServiceModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;

    .line 65
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isCABServiceEnabled()Z

    move-result v0

    return v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/scab/CABServiceModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 65
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onJanskySITTokenUpdated(Ljava/lang/String;)V

    return-void
.end method

.method private clearSharedPref()V
    .locals 3

    .line 1503
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clearSharedPref"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1504
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    const-string v1, "cab_preference"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1505
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1506
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 1507
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1508
    return-void
.end method

.method private deregisterSetPrimarySwitchObserver()V
    .locals 2

    .line 309
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mSetPrimarySwitchObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mSetPrimarySwitchObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 311
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deregisterSetPrimarySwitchObserver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    :cond_0
    return-void
.end method

.method private getAssociatedIds()Ljava/lang/String;
    .locals 5

    .line 1540
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getAssociatedMsisdns()Ljava/util/List;

    move-result-object v0

    .line 1541
    .local v0, "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1542
    .local v1, "builder":Ljava/lang/StringBuilder;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1543
    .local v3, "msisdn":Ljava/lang/String;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->getIMPU(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1544
    const/16 v4, 0x2c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1545
    .end local v3    # "msisdn":Ljava/lang/String;
    goto :goto_0

    .line 1546
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 1547
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 1549
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private getBoolean(Ljava/lang/String;)Z
    .locals 5
    .param p1, "key"    # Ljava/lang/String;

    .line 1496
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "cab_preference"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1497
    .local v0, "settings":Landroid/content/SharedPreferences;
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 1498
    .local v1, "value":Z
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get Boolean "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1499
    return v1
.end method

.method private getIMPU(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 1553
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getIMPU"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1554
    const-string/jumbo v0, "sip:\\d+@[[\\w\\-]\\.]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 1555
    .local v0, "IMPU_PATERN":Ljava/util/regex/Pattern;
    const/4 v1, 0x0

    .line 1556
    .local v1, "retVal":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImpu:Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1557
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImpu:Ljava/lang/String;

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    iget-object v4, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImpu:Ljava/lang/String;

    const/16 v5, 0x40

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 1558
    .local v2, "localMSISDN":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImpu:Ljava/lang/String;

    invoke-virtual {v3, v2, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 1560
    .end local v2    # "localMSISDN":Ljava/lang/String;
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1561
    return-object v1
.end method

.method private getRetryAfter(Ljava/lang/String;)J
    .locals 6
    .param p1, "retryAfter"    # Ljava/lang/String;

    .line 1511
    const-wide/16 v0, 0x0

    .line 1513
    .local v0, "val":J
    :try_start_0
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v0, v2

    .line 1517
    goto :goto_0

    .line 1514
    :catch_0
    move-exception v2

    .line 1516
    .local v2, "e":Ljava/lang/NumberFormatException;
    sget-object v3, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getRetryAfter"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/NumberFormatException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1518
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    return-wide v0
.end method

.method private getSIT(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 1531
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSIT for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1532
    if-nez p1, :cond_0

    .line 1533
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    iget-wide v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getServiceInstanceToken(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1535
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    iget-wide v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-virtual {v0, p1, v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getServiceInstanceToken(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "key"    # Ljava/lang/String;

    .line 1481
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    const-string v1, "cab_preference"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1482
    .local v0, "settings":Landroid/content/SharedPreferences;
    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1483
    .local v1, "value":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "get String "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1484
    return-object v1
.end method

.method private getXUI(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 1522
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getXUI for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1523
    if-nez p1, :cond_0

    .line 1524
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmail:Ljava/lang/String;

    return-object v0

    .line 1526
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mMsisdnBanMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private isCABServiceEnabled()Z
    .locals 3

    .line 534
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isCABServiceEnabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mServiceEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 536
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "service is not enabled."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 537
    return v1

    .line 539
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    if-nez v0, :cond_1

    .line 540
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "stack is not ready."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    return v1

    .line 543
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "service is ready."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 544
    const/4 v0, 0x1

    return v0
.end method

.method private isValidDownloadCondition(Ljava/lang/String;)Z
    .locals 4
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 634
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isValidDownloadCondition: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isCABServiceEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 636
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "CAB service is not available."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    return v1

    .line 639
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskySetupComplete:Z

    if-nez v0, :cond_1

    .line 640
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Jansky set up not complete."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    return v1

    .line 643
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->isLineCabReady(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 644
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Line is not ready for sync: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    return v1

    .line 648
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private isValidUploadCondition(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;)Z
    .locals 3
    .param p1, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 602
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isCABServiceEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 603
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "CAB service is not available."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    return v1

    .line 606
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskySetupComplete:Z

    if-nez v0, :cond_1

    .line 607
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Jansky set up not complete."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    return v1

    .line 610
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    sget-object v2, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    if-eq v0, v2, :cond_2

    .line 611
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Not primary."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    return v1

    .line 614
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmail:Ljava/lang/String;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 618
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mImpu:Ljava/lang/String;

    if-nez v0, :cond_4

    .line 619
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "not registered"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    return v1

    .line 623
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-eq p1, v0, :cond_5

    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-eq p1, v0, :cond_5

    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_MODIFY:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-ne p1, v0, :cond_6

    .line 626
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "there exists pending upload request, ignore and wait full put."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    return v1

    .line 630
    :cond_6
    const/4 v0, 0x1

    return v0

    .line 615
    :cond_7
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "email is null or empty"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    return v1
.end method

.method private loadMsisdnBanMap()V
    .locals 7

    .line 1461
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "loadMsisdnBanMap()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1462
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getBusinsessLines()Ljava/util/List;

    move-result-object v0

    .line 1463
    .local v0, "msisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1464
    .local v2, "msisdn":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ban_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1465
    .local v3, "banId":Ljava/lang/String;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1466
    iget-object v4, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mMsisdnBanMap:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1467
    sget-object v4, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "msisdn: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", ban: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1469
    .end local v2    # "msisdn":Ljava/lang/String;
    .end local v3    # "banId":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 1470
    :cond_1
    return-void
.end method

.method private loadUUID()V
    .locals 4

    .line 1438
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1439
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadUUID(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1440
    return-void

    .line 1443
    :cond_0
    const-string/jumbo v0, "uuid"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1444
    .local v1, "uuid":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 1445
    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    .line 1446
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadUUID() UUID_KEY: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1448
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    const-string/jumbo v3, "phone"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 1449
    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 1450
    if-eqz v1, :cond_2

    .line 1451
    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1452
    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    .line 1453
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "loadUUID() TELEPHONY_SERVICE: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1455
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "cannot get uuid"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1458
    :goto_0
    return-void
.end method

.method private notifyClientFailed(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V
    .locals 3
    .param p1, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .param p2, "requestId"    # I

    .line 1393
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyClientFailed:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1395
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABServiceModule$Operation:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1415
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p2, p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanupDuplicate(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)V

    .line 1418
    goto :goto_0

    .line 1413
    :cond_1
    goto :goto_0

    .line 1406
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p2, p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanupDuplicate(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)V

    .line 1409
    goto :goto_0

    .line 1399
    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 1400
    const-string/jumbo v0, "pending_upload"

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveBoolean(ZLjava/lang/String;)V

    .line 1401
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanupConsumerTable()V

    .line 1403
    nop

    .line 1422
    :goto_0
    return-void
.end method

.method private onAddNewContacts(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 690
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onAddNewContacts "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidUploadCondition(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 692
    return-void

    .line 694
    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 695
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 696
    .local v0, "requestId":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v3, 0x1

    invoke-virtual {v1, p1, v0, v2, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addConsumerContacts(Ljava/util/List;Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Z)V

    .line 697
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processPendingRequests(Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;)V

    .line 699
    .end local v0    # "requestId":Ljava/lang/String;
    :cond_1
    return-void
.end method

.method private onAddNewContactsComplete(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V
    .locals 11
    .param p1, "requestId"    # I
    .param p2, "response"    # Lcom/sec/internal/ims/xdm/event/XdmResponse;

    .line 1029
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAddNewContactsComplete(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 1031
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onAddNewContactsComplete(): successful."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1032
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 1033
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    const-string v1, "etag"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1035
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateConsumerRequestStatus(II)V

    .line 1039
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    goto :goto_0

    .line 1041
    :cond_0
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->getErrorStrategy(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    move-result-object v0

    .line 1043
    .local v0, "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    iget-object v1, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mRetryAfter:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getRetryAfter(Ljava/lang/String;)J

    move-result-wide v9

    .line 1044
    .local v9, "retryAfterSeconds":J
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onAddNewContactsComplete(), error code:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", reason:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mReason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", retry strategy:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", retry after seconds:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1049
    iget v4, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v7, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    move-object v2, p0

    move-object v3, v0

    move-wide v5, v9

    move v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->postProcessXDMResponseError(Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 1052
    .end local v0    # "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .end local v9    # "retryAfterSeconds":J
    :goto_0
    return-void
.end method

.method private onBufferDBReadResult(Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;)V
    .locals 4
    .param p1, "result"    # Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;

    .line 524
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isCABServiceEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 525
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "CAB service is not available."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    return-void

    .line 529
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-wide v1, p1, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;->mNotifyRowId:J

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateBusinessRequestStatus(JI)V

    .line 531
    return-void
.end method

.method private onDeleteAllConsumerContacts()V
    .locals 11

    .line 794
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeleteAllConsumerContacts()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 795
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 798
    .local v1, "xui":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanupConsumerTable()V

    .line 799
    new-instance v2, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 802
    const/4 v3, -0x1

    const/16 v5, 0x13

    invoke-virtual {p0, v5, v3, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v8

    .line 803
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getAssociatedIds()Ljava/lang/String;

    move-result-object v10

    const/4 v5, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v10}, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v2

    .line 804
    .local v0, "params":Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->deleteContact(Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;)V

    .line 805
    return-void
.end method

.method private onDeleteAllConsumerContactsCompleted(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V
    .locals 11
    .param p1, "requestId"    # I
    .param p2, "response"    # Lcom/sec/internal/ims/xdm/event/XdmResponse;

    .line 985
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDeleteAllConsumerContactsCompleted(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 987
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeleteAllConsumerContactsCompleted(): successful."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 988
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 989
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    const-string v1, "etag"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 991
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string/jumbo v1, "pending_upload"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveBoolean(ZLjava/lang/String;)V

    goto :goto_0

    .line 993
    :cond_0
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->getErrorStrategy(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    move-result-object v0

    .line 995
    .local v0, "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    iget-object v1, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mRetryAfter:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getRetryAfter(Ljava/lang/String;)J

    move-result-wide v9

    .line 996
    .local v9, "retryAfterSeconds":J
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDeleteAllConsumerContactsCompleted(), error code:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", reason:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mReason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", retry strategy:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", retry after seconds:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 999
    iget v4, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v7, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    move-object v2, p0

    move-object v3, v0

    move-wide v5, v9

    move v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->postProcessXDMResponseError(Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 1002
    .end local v0    # "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .end local v9    # "retryAfterSeconds":J
    :goto_0
    return-void
.end method

.method private onDeleteCompleted(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V
    .locals 11
    .param p1, "requestId"    # I
    .param p2, "response"    # Lcom/sec/internal/ims/xdm/event/XdmResponse;

    .line 961
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDeleteCompleted(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 962
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 963
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeleteCompleted(): successful."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 964
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 965
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    const-string v1, "etag"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 967
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateConsumerRequestStatus(II)V

    .line 971
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    goto :goto_0

    .line 973
    :cond_0
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->getErrorStrategy(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    move-result-object v0

    .line 975
    .local v0, "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    iget-object v1, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mRetryAfter:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getRetryAfter(Ljava/lang/String;)J

    move-result-wide v9

    .line 976
    .local v9, "retryAfterSeconds":J
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDeleteCompleted(), error code:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", reason:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mReason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", retry strategy:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", retry after seconds:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 979
    iget v4, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v7, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    move-object v2, p0

    move-object v3, v0

    move-wide v5, v9

    move v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->postProcessXDMResponseError(Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 982
    .end local v0    # "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .end local v9    # "retryAfterSeconds":J
    :goto_0
    return-void
.end method

.method private onDeleteContacts(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 714
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDeleteContacts"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidUploadCondition(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 716
    return-void

    .line 718
    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 719
    .local v0, "requestId":Ljava/lang/String;
    if-eqz p1, :cond_1

    .line 720
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v3, 0x1

    invoke-virtual {v1, p1, v0, v2, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addConsumerContacts(Ljava/util/List;Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Z)V

    .line 721
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processPendingRequests(Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;)V

    .line 723
    :cond_1
    return-void
.end method

.method private onDownloadAddContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V
    .locals 8
    .param p1, "notification"    # Lcom/sec/internal/ims/scab/XDMPushNotification;

    .line 839
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadAddContactsFromPushNotification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iget-object v6, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 843
    .local v0, "reqId":I
    new-instance v1, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;

    iget v2, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactPosition:I

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactId:Ljava/lang/String;

    const-string v4, "contact"

    const-string v5, "id"

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 846
    .local v1, "node":Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;
    iget-object v2, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadAddModifyContacts(ILjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;)V

    .line 848
    return-void
.end method

.method private onDownloadAddModifyContacts(ILjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;)V
    .locals 11
    .param p1, "reqId"    # I
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "impu"    # Ljava/lang/String;
    .param p4, "node"    # Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;

    .line 826
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadAddContacts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    if-ltz p1, :cond_0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    .line 828
    new-instance v0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;

    sget-object v4, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;->OMA_CAB_AB:Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;

    const/16 v1, 0xa

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 830
    invoke-virtual {p0, v1, p1, v2, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    const/16 v9, 0xc

    .line 831
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v2, v0

    move-object v3, p3

    move-object v5, p2

    move-object v7, p4

    move-object v8, p0

    invoke-direct/range {v2 .. v10}, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;Ljava/lang/String;Landroid/os/Message;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;Landroid/os/Handler;ILjava/lang/Object;)V

    .line 832
    .local v0, "params":Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->downloadContacts(Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;)V

    .line 833
    .end local v0    # "params":Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;
    goto :goto_0

    .line 834
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "invalid parameters."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    :goto_0
    return-void
.end method

.method private onDownloadAddModifyContactsFromFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V
    .locals 5
    .param p1, "request"    # Lcom/sec/internal/ims/scab/CABBusinessRequest;

    .line 863
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadAddContactsFromFailedHistory"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidDownloadCondition(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 865
    new-instance v0, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;

    iget v1, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMContactPosition:I

    iget-object v2, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMContactId:Ljava/lang/String;

    const-string v3, "contact"

    const-string v4, "id"

    invoke-direct {v0, v3, v1, v4, v2}, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 868
    .local v0, "node":Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;
    iget v1, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRequestId:I

    iget-object v2, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mFileName:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mIMPU:Ljava/lang/String;

    invoke-direct {p0, v1, v2, v3, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadAddModifyContacts(ILjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;)V

    .line 870
    .end local v0    # "node":Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;
    goto :goto_0

    .line 871
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "null request"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 873
    :goto_0
    return-void
.end method

.method private onDownloadBusinessCompleted(Lcom/sec/internal/ims/xdm/event/XdmResponse;I)V
    .locals 11
    .param p1, "response"    # Lcom/sec/internal/ims/xdm/event/XdmResponse;
    .param p2, "downloadReqId"    # I

    .line 1055
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDownloadCompleted(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1056
    iget v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 1057
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 1058
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    const-string v1, "etag"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1060
    :cond_0
    iget v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->getErrorStrategy(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    move-result-object v0

    .line 1062
    .local v0, "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mRetryAfter:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getRetryAfter(Ljava/lang/String;)J

    move-result-wide v9

    .line 1063
    .local v9, "retryAfterSeconds":J
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDownloadCompleted(), error code:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", reason:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mReason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", retry strategy:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", retry after seconds:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1067
    iget v4, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v7, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    move-object v2, p0

    move-object v3, v0

    move-wide v5, v9

    move v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->postProcessXDMResponseError(Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 1070
    .end local v0    # "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .end local v9    # "retryAfterSeconds":J
    :goto_0
    return-void
.end method

.method private onDownloadConsumerCompleted(Lcom/sec/internal/ims/xdm/event/XdmResponse;I)V
    .locals 4
    .param p1, "response"    # Lcom/sec/internal/ims/xdm/event/XdmResponse;
    .param p2, "downloadReqId"    # I

    .line 1073
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDownloadCompleted(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    iget v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    const/4 v1, 0x1

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_2

    .line 1075
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1076
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->loadUUID()V

    .line 1078
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v2, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mUuid:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1079
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 1080
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    const-string v2, "etag"

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1081
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    iget-wide v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->setIsPrimary(ZJ)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1082
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    goto :goto_0

    .line 1085
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    const/4 v1, 0x0

    iget-wide v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->setIsPrimary(ZJ)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1086
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->SECONDARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    goto :goto_0

    .line 1089
    :cond_2
    iget v0, p1, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    const/16 v2, 0x194

    if-ne v0, v2, :cond_3

    .line 1090
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    iget-wide v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->setIsPrimary(ZJ)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1091
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    .line 1094
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequestRowId(I)J

    move-result-wide v0

    .line 1095
    .local v0, "reqRowId":J
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v3, 0x3

    invoke-virtual {v2, v0, v1, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateBusinessRequestStatus(JI)V

    .line 1096
    return-void
.end method

.method private onDownloadContacts(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 14
    .param p1, "reqId"    # I
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "xui"    # Ljava/lang/String;
    .param p4, "sit"    # Ljava/lang/String;

    .line 726
    move-object v10, p0

    move v11, p1

    move-object/from16 v12, p3

    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadContacts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    if-ltz v11, :cond_1

    if-eqz p2, :cond_1

    if-eqz v12, :cond_1

    .line 730
    iget-object v0, v10, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmail:Ljava/lang/String;

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eqz v0, :cond_0

    .line 731
    new-instance v13, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;

    sget-object v3, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;->OMA_CAB_AB:Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;

    const/16 v0, 0xb

    .line 732
    invoke-virtual {p0, v0, p1, v2, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, -0x1

    .line 734
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object v0, v13

    move-object/from16 v1, p3

    move-object v2, v3

    move-object/from16 v3, p2

    move-object/from16 v9, p4

    invoke-direct/range {v0 .. v9}, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;Ljava/lang/String;Landroid/os/Message;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;Landroid/os/Handler;ILjava/lang/Object;Ljava/lang/String;)V

    .local v0, "params":Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;
    goto :goto_0

    .line 736
    .end local v0    # "params":Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;
    :cond_0
    new-instance v13, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;

    sget-object v3, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;->OMA_CAB_AB:Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;

    const/16 v0, 0xa

    .line 737
    invoke-virtual {p0, v0, p1, v2, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v7, 0xc

    .line 739
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object v0, v13

    move-object/from16 v1, p3

    move-object v2, v3

    move-object/from16 v3, p2

    move-object v6, p0

    move-object/from16 v9, p4

    invoke-direct/range {v0 .. v9}, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$DocType;Ljava/lang/String;Landroid/os/Message;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;Landroid/os/Handler;ILjava/lang/Object;Ljava/lang/String;)V

    .line 741
    .restart local v0    # "params":Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;
    :goto_0
    iget-object v1, v10, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->downloadContacts(Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;)V

    .line 742
    iget-object v1, v10, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequestRowId(I)J

    move-result-wide v1

    .line 743
    .local v1, "reqRowId":J
    iget-object v3, v10, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v4, 0x1

    invoke-virtual {v3, v1, v2, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateBusinessRequestStatus(JI)V

    .line 744
    .end local v0    # "params":Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsParams;
    .end local v1    # "reqRowId":J
    goto :goto_1

    .line 745
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "failed to create request."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    :goto_1
    return-void
.end method

.method private onDownloadContactsFromClient(Ljava/lang/String;I)V
    .locals 7
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "isReady"    # I

    .line 750
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDownloadContactsFromClient(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", isReady:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    if-ne p2, v2, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 752
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->setLineCABReady(Ljava/lang/String;I)V

    .line 753
    if-ne p2, v2, :cond_3

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidDownloadCondition(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 754
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 755
    .local v0, "xui":Ljava/lang/String;
    if-nez v0, :cond_1

    .line 756
    const-string v0, ""

    .line 758
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    sget-object v3, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    sget-object v4, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const-string v6, "address-book.xml"

    move-object v2, p1

    move-object v5, v0

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 760
    .local v1, "reqId":I
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onDownloadContactsFromClient(): xui: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", msisdn: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 762
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 763
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "address-book.xml"

    invoke-direct {p0, v1, v3, v0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContacts(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 765
    :cond_2
    new-instance v2, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmail:Ljava/lang/String;

    const/16 v4, 0xe

    const/4 v5, -0x1

    .line 766
    invoke-virtual {p0, v4, v1, v5}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;-><init>(Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;)V

    .line 767
    .local v2, "params":Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;
    const/16 v3, 0xd

    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 770
    .end local v0    # "xui":Ljava/lang/String;
    .end local v1    # "reqId":I
    .end local v2    # "params":Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;
    :cond_3
    :goto_1
    return-void
.end method

.method private onDownloadContactsFromFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V
    .locals 4
    .param p1, "request"    # Lcom/sec/internal/ims/scab/CABBusinessRequest;

    .line 816
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadContactsFromFailedHistory"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidDownloadCondition(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 818
    iget v0, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRequestId:I

    iget-object v1, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mFileName:Ljava/lang/String;

    iget-object v2, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mIMPU:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContacts(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 820
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "null request"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    :goto_0
    return-void
.end method

.method private onDownloadContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V
    .locals 8
    .param p1, "notification"    # Lcom/sec/internal/ims/scab/XDMPushNotification;

    .line 808
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadContactsFromPushNotification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iget-object v6, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 812
    .local v0, "reqId":I
    iget-object v1, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    const-string v2, "address-book.xml"

    const/4 v3, 0x0

    invoke-direct {p0, v0, v2, v1, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContacts(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 813
    return-void
.end method

.method private onDownloadContactsReceived(Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;I)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;
    .param p2, "reqId"    # I

    .line 1099
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDownloadContentReceived(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    iget-object v0, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;->mContacts:Ljava/util/List;

    .line 1101
    .local v0, "contactList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1102
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessContacts(Ljava/util/List;I)V

    .line 1103
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1106
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;->mState:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    sget-object v2, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    if-ne v1, v2, :cond_1

    .line 1107
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequestRowId(I)J

    move-result-wide v1

    .line 1108
    .local v1, "reqRowId":J
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v4, 0x2

    invoke-virtual {v3, v1, v2, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateBusinessRequestStatus(JI)V

    .line 1109
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/scab/CABServiceModule$NotifyClient;->notifyBusinessContactsAdded(Landroid/content/Context;J)V

    .line 1111
    .end local v1    # "reqRowId":J
    :cond_1
    return-void
.end method

.method private onDownloadDeleteContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V
    .locals 11
    .param p1, "notification"    # Lcom/sec/internal/ims/scab/XDMPushNotification;

    .line 876
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadAddContactsFromPushNotification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->DELETE:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iget-object v6, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 880
    .local v0, "reqId":I
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequestRowId(I)J

    move-result-wide v9

    .line 881
    .local v9, "reqRowId":J
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-object v5, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactId:Ljava/lang/String;

    sget-object v6, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    iget-object v7, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    const/4 v8, 0x1

    move-wide v3, v9

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->insertDeletedBusinessContact(JLjava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;I)V

    .line 883
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v1, v9, v10}, Lcom/sec/internal/ims/scab/CABServiceModule$NotifyClient;->notifyBusinessContactsDeleted(Landroid/content/Context;J)V

    .line 884
    return-void
.end method

.method private onDownloadModifyContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V
    .locals 8
    .param p1, "notification"    # Lcom/sec/internal/ims/scab/XDMPushNotification;

    .line 851
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDownloadModifyContactsFromPushNotification"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    sget-object v5, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    iget-object v6, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 855
    .local v0, "reqId":I
    new-instance v1, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;

    iget v2, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactPosition:I

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mContactId:Ljava/lang/String;

    const-string v4, "contact"

    const-string v5, "id"

    invoke-direct {v1, v4, v2, v5, v3}, Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 858
    .local v1, "node":Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;
    iget-object v2, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mFileName:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mIMPU:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadAddModifyContacts(ILjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/xdm/event/XdmFetchDocumentParams$NodeSelector;)V

    .line 860
    return-void
.end method

.method private onGetBanDone(Ljava/util/List;I)V
    .locals 7
    .param p2, "reqId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/data/BanResponse;",
            ">;I)V"
        }
    .end annotation

    .line 909
    .local p1, "banIds":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/data/BanResponse;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onGetBanDone(): reqId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 911
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/scab/data/BanResponse;

    .line 912
    .local v1, "ban":Lcom/sec/internal/ims/scab/data/BanResponse;
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/BanResponse;->mBanId:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/BanResponse;->mMSISDNs:Ljava/util/List;

    if-eqz v2, :cond_0

    .line 913
    iget-object v2, v1, Lcom/sec/internal/ims/scab/data/BanResponse;->mMSISDNs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 914
    .local v3, "msisdn":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mMsisdnBanMap:Ljava/util/Map;

    iget-object v5, v1, Lcom/sec/internal/ims/scab/data/BanResponse;->mBanId:Ljava/lang/String;

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 915
    iget-object v4, v1, Lcom/sec/internal/ims/scab/data/BanResponse;->mBanId:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ban_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 916
    .end local v3    # "msisdn":Ljava/lang/String;
    goto :goto_1

    .line 918
    .end local v1    # "ban":Lcom/sec/internal/ims/scab/data/BanResponse;
    :cond_0
    goto :goto_0

    .line 919
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequest(I)Lcom/sec/internal/ims/scab/CABBusinessRequest;

    move-result-object v0

    .line 920
    .local v0, "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    if-nez v0, :cond_2

    .line 921
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "null request: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    return-void

    .line 924
    :cond_2
    iget v1, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRequestId:I

    iget-object v2, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mFileName:Ljava/lang/String;

    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    .line 925
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 924
    invoke-direct {p0, v1, v2, v3, v4}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContacts(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    .end local v0    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    goto :goto_2

    .line 927
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onGetBanDone(): null or empty"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    :goto_2
    return-void
.end method

.method private onJanskySITTokenUpdated(Ljava/lang/String;)V
    .locals 5
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 887
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedBusinessRequestIds:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 888
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedBusinessRequestIds:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 889
    .local v1, "reqId":I
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequest(I)Lcom/sec/internal/ims/scab/CABBusinessRequest;

    move-result-object v2

    .line 890
    .local v2, "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    if-eqz v2, :cond_0

    .line 891
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->processDownloadRequestsInFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V

    .line 893
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedBusinessRequestIds:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 894
    .end local v1    # "reqId":I
    .end local v2    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    goto :goto_0

    .line 897
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 898
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedConsumerRequestIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 899
    .restart local v1    # "reqId":I
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerRequest(I)Lcom/sec/internal/ims/scab/CABConsumerRequest;

    move-result-object v2

    .line 900
    .local v2, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    if-eqz v2, :cond_2

    .line 901
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->processConsumerRequest(Lcom/sec/internal/ims/scab/CABConsumerRequest;)V

    .line 903
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedConsumerRequestIds:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 904
    .end local v1    # "reqId":I
    .end local v2    # "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    goto :goto_1

    .line 906
    :cond_3
    return-void
.end method

.method private onModifyComplete(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V
    .locals 11
    .param p1, "requestId"    # I
    .param p2, "response"    # Lcom/sec/internal/ims/xdm/event/XdmResponse;

    .line 1005
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateComplete(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1006
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    .line 1007
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onUpdateComplete(): successful."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1008
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 1009
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    const-string v1, "etag"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateConsumerRequestStatus(II)V

    .line 1015
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    goto :goto_0

    .line 1017
    :cond_0
    iget v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_MODIFY:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->getErrorStrategy(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    move-result-object v0

    .line 1019
    .local v0, "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    iget-object v1, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mRetryAfter:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getRetryAfter(Ljava/lang/String;)J

    move-result-wide v9

    .line 1020
    .local v9, "retryAfterSeconds":J
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onUpdateComplete(), error code:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", reason:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mReason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", retry strategy:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", retry after seconds:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1023
    iget v4, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    sget-object v7, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_MODIFY:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    move-object v2, p0

    move-object v3, v0

    move-wide v5, v9

    move v8, p1

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->postProcessXDMResponseError(Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 1026
    .end local v0    # "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .end local v9    # "retryAfterSeconds":J
    :goto_0
    return-void
.end method

.method private onModifyContacts(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 702
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onModifyContacts: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_MODIFY:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidUploadCondition(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 704
    return-void

    .line 706
    :cond_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 707
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 708
    .local v0, "requestId":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v3, 0x1

    invoke-virtual {v1, p1, v0, v2, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addConsumerContacts(Ljava/util/List;Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Z)V

    .line 709
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processPendingRequests(Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;)V

    .line 711
    .end local v0    # "requestId":Ljava/lang/String;
    :cond_1
    return-void
.end method

.method private onPrimaryAccountChecking()V
    .locals 7

    .line 773
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onPrimaryAccountChecking()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 775
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->setLineCABReady(Ljava/lang/String;I)V

    .line 777
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 779
    .local v0, "xui":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    sget-object v3, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    sget-object v4, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const-string v2, ""

    const-string v6, "address-book.xml"

    move-object v5, v0

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 781
    .local v1, "reqId":I
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onPrimaryAccountChecking(): xui: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", msisdn: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 784
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "address-book.xml"

    invoke-direct {p0, v1, v3, v0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContacts(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    .end local v0    # "xui":Ljava/lang/String;
    .end local v1    # "reqId":I
    :cond_0
    goto :goto_0

    .line 788
    :cond_1
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->removeMessages(I)V

    .line 789
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 791
    :goto_0
    return-void
.end method

.method private onProcessConsumerRequest(Lcom/sec/internal/ims/scab/CABConsumerRequest;)V
    .locals 18
    .param p1, "request"    # Lcom/sec/internal/ims/scab/CABConsumerRequest;

    .line 1185
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onProcessConsumerRequest(): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1186
    if-nez v1, :cond_0

    .line 1187
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "null request, skip."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1188
    return-void

    .line 1190
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    const/4 v3, 0x1

    if-nez v2, :cond_1

    .line 1191
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "etag is null."

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1193
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 1194
    iget-object v2, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const-string/jumbo v3, "pending_upload"

    invoke-direct {v0, v2, v3}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveBoolean(ZLjava/lang/String;)V

    .line 1195
    return-void

    .line 1198
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABBufferDBAccessor$Action:[I

    iget-object v4, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-virtual {v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ordinal()I

    move-result v4

    aget v2, v2, v4

    const-string v4, ", contacts:"

    const/4 v5, -0x1

    const-string v6, "-"

    const-string/jumbo v7, "range:"

    const/4 v8, 0x0

    if-eq v2, v3, :cond_6

    const/4 v9, 0x2

    if-eq v2, v9, :cond_4

    const/4 v9, 0x3

    if-eq v2, v9, :cond_2

    .line 1261
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown action: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-virtual {v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 1240
    :cond_2
    iget-object v2, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContactsDbReader:Lcom/sec/internal/ims/scab/CABContactsDbReader;

    iget-object v9, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->readContacts(Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;)Ljava/util/List;

    move-result-object v2

    .line 1241
    .local v2, "uploadContacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    sget-object v9, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1242
    if-eqz v2, :cond_3

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 1243
    new-instance v4, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;

    invoke-direct {v0, v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1244
    const/4 v6, 0x0

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/scab/Contact;

    iget-object v11, v7, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    iget-object v12, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    iget-object v13, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 1245
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v14, v6

    check-cast v14, Lcom/sec/internal/ims/scab/Contact;

    const/16 v6, 0x8

    iget v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    .line 1246
    invoke-virtual {v0, v6, v7, v5}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v15

    .line 1247
    invoke-direct {v0, v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1248
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getAssociatedIds()Ljava/lang/String;

    move-result-object v17

    move-object v9, v4

    invoke-direct/range {v9 .. v17}, Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/scab/Contact;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 1249
    .local v4, "updateParams":Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;
    iget-object v5, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/scab/CABXdmManager;->modifyContact(Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;)V

    .line 1250
    iget-object v5, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget v6, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    invoke-virtual {v5, v6, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateConsumerRequestStatus(II)V

    .line 1251
    .end local v4    # "updateParams":Lcom/sec/internal/ims/xdm/event/XdmModifyContactParams;
    goto/16 :goto_0

    .line 1252
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No contacts to MODIFY for request: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1254
    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-wide v4, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->completeConsumerRequestByRowId(J)V

    .line 1255
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    .line 1258
    goto/16 :goto_0

    .line 1220
    .end local v2    # "uploadContacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    :cond_4
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1221
    iget-object v2, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-wide v9, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    invoke-virtual {v2, v9, v10}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerContactIds(J)Ljava/util/List;

    move-result-object v2

    .line 1222
    .local v2, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    .line 1223
    new-instance v4, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;

    invoke-direct {v0, v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iget-object v6, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    iget-wide v6, v6, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    .line 1224
    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    iget-object v13, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    const/16 v6, 0x9

    iget v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    .line 1226
    invoke-virtual {v0, v6, v7, v5}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v14

    .line 1227
    invoke-direct {v0, v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getAssociatedIds()Ljava/lang/String;

    move-result-object v16

    move-object v9, v4

    invoke-direct/range {v9 .. v16}, Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 1228
    .local v4, "params":Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;
    iget-object v5, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/scab/CABXdmManager;->deleteContact(Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;)V

    .line 1229
    iget-object v5, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget v6, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    invoke-virtual {v5, v6, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateConsumerRequestStatus(II)V

    .line 1230
    .end local v4    # "params":Lcom/sec/internal/ims/xdm/event/XdmDeleteContactParams;
    goto/16 :goto_0

    .line 1231
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No contacts to DELETE for request: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1233
    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-wide v4, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->completeConsumerRequestByRowId(J)V

    .line 1234
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    .line 1237
    goto/16 :goto_0

    .line 1200
    .end local v2    # "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_6
    iget-object v2, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContactsDbReader:Lcom/sec/internal/ims/scab/CABContactsDbReader;

    iget-object v9, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->readContacts(Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;)Ljava/util/List;

    move-result-object v2

    .line 1201
    .local v2, "uploadContacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    sget-object v9, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1202
    if-eqz v2, :cond_7

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 1203
    new-instance v4, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;

    invoke-direct {v0, v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iget-object v13, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    iget-object v14, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    const/4 v6, 0x7

    iget v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    .line 1205
    invoke-virtual {v0, v6, v7, v5, v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v15

    .line 1206
    invoke-direct {v0, v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getAssociatedIds()Ljava/lang/String;

    move-result-object v17

    move-object v10, v4

    move-object v12, v2

    invoke-direct/range {v10 .. v17}, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    .line 1207
    .local v4, "uploadParams":Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;
    sget-object v5, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "params: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1208
    iget-object v5, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/scab/CABXdmManager;->uploadContacts(Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;)V

    .line 1209
    iget-object v5, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget v6, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    invoke-virtual {v5, v6, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateConsumerRequestStatus(II)V

    .line 1210
    .end local v4    # "uploadParams":Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;
    goto :goto_0

    .line 1211
    :cond_7
    sget-object v3, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "No contacts to ADD for request: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1213
    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    iget-wide v4, v1, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->completeConsumerRequestByRowId(J)V

    .line 1214
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    .line 1217
    nop

    .line 1263
    .end local v2    # "uploadContacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    :goto_0
    return-void
.end method

.method private onRetryOperation(III)V
    .locals 5
    .param p1, "reqId"    # I
    .param p2, "operation"    # I
    .param p3, "statusCode"    # I

    .line 1120
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRetryOperation "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", etag: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1121
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v0

    const/16 v1, 0x191

    const/4 v2, 0x0

    if-ne p2, v0, :cond_5

    .line 1122
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequest(I)Lcom/sec/internal/ims/scab/CABBusinessRequest;

    move-result-object v0

    .line 1123
    .local v0, "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    if-nez v0, :cond_0

    .line 1124
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "failed to get request, skip."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 1126
    :cond_0
    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    if-eqz v3, :cond_4

    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 1129
    :cond_1
    if-ne p3, v1, :cond_3

    .line 1130
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedBusinessRequestIds:Ljava/util/Map;

    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1131
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedBusinessRequestIds:Ljava/util/Map;

    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1133
    :cond_2
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1134
    .local v1, "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1135
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedBusinessRequestIds:Ljava/util/Map;

    iget-object v4, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1137
    .end local v1    # "set":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    .line 1138
    invoke-static {v3}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildRefreshSitUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 1137
    invoke-virtual {v1, v3, v4, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_2

    .line 1142
    :cond_3
    iget-object v1, v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->processDownloadRequestsInFailedHistory(Ljava/lang/String;)V

    goto :goto_2

    .line 1127
    :cond_4
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "MSISDN is empty or null, skip."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1146
    .end local v0    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    :goto_2
    goto :goto_3

    .line 1147
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerRequest(I)Lcom/sec/internal/ims/scab/CABConsumerRequest;

    move-result-object v0

    .line 1148
    .local v0, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    if-nez v0, :cond_6

    .line 1149
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "failed to get request. skip."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1151
    :cond_6
    if-ne p3, v1, :cond_7

    .line 1152
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUnauthorizedConsumerRequestIds:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1153
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    .line 1154
    invoke-static {v3}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildRefreshSitUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 1153
    invoke-virtual {v1, v3, v4, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_3

    .line 1158
    :cond_7
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v1

    if-ne p2, v1, :cond_8

    .line 1160
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 1161
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string/jumbo v2, "pending_upload"

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveBoolean(ZLjava/lang/String;)V

    .line 1162
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "wait for next FULL PUT request from client"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1164
    :cond_8
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onProcessConsumerRequest(Lcom/sec/internal/ims/scab/CABConsumerRequest;)V

    .line 1169
    .end local v0    # "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    :goto_3
    return-void
.end method

.method private onUploadComplete(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V
    .locals 12
    .param p1, "requestId"    # I
    .param p2, "response"    # Lcom/sec/internal/ims/xdm/event/XdmResponse;

    .line 932
    iget v7, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mStatusCode:I

    .line 933
    .local v7, "errorCode":I
    iget-object v8, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    .line 934
    .local v8, "eTag":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUploadComplete(), recevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    const/16 v0, 0xc8

    if-eq v7, v0, :cond_1

    const/16 v0, 0xc9

    if-ne v7, v0, :cond_0

    goto :goto_0

    .line 948
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-static {v7, v0}, Lcom/sec/internal/ims/scab/CABServiceModule$XdmResponseError;->getErrorStrategy(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    move-result-object v9

    .line 950
    .local v9, "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mRetryAfter:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getRetryAfter(Ljava/lang/String;)J

    move-result-wide v10

    .line 951
    .local v10, "retryAfterSeconds":J
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUploadComplete(), error code:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", reason:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mReason:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", retry strategy:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", retry after seconds:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    sget-object v5, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    move-object v0, p0

    move-object v1, v9

    move v2, v7

    move-wide v3, v10

    move v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/scab/CABServiceModule;->postProcessXDMResponseError(Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    goto :goto_1

    .line 936
    .end local v9    # "strategy":Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .end local v10    # "retryAfterSeconds":J
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onUploadComplete(): successful."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    iget-object v0, p2, Lcom/sec/internal/ims/xdm/event/XdmResponse;->mEtag:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 938
    const-string v0, "etag"

    invoke-direct {p0, v8, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveString(Ljava/lang/String;Ljava/lang/String;)V

    .line 939
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 940
    const-string/jumbo v1, "pending_upload"

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveBoolean(ZLjava/lang/String;)V

    .line 942
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateConsumerRequestStatus(II)V

    .line 946
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    .line 958
    :goto_1
    return-void
.end method

.method private onUploadContacts(Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 652
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUploadContacts: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidUploadCondition(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 654
    return-void

    .line 656
    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    .line 657
    .local v0, "requestClientId":Ljava/lang/String;
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 658
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/sec/internal/ims/scab/CABServiceModule$7;

    invoke-direct {v2, p0, p1, v0}, Lcom/sec/internal/ims/scab/CABServiceModule$7;-><init>(Lcom/sec/internal/ims/scab/CABServiceModule;Ljava/util/List;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 672
    .local v1, "t":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 673
    .end local v1    # "t":Ljava/lang/Thread;
    goto :goto_0

    .line 675
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addConsumerContactsForFullUpload(ILjava/lang/String;)V

    .line 676
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 677
    new-instance v11, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getXUI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mUUID:Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    const/4 v3, 0x6

    .line 678
    invoke-virtual {p0, v3, v2, v2, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 679
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->getSIT(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getAssociatedIds()Ljava/lang/String;

    move-result-object v10

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v11

    .line 680
    .local v1, "uploadParams":Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/scab/CABXdmManager;->uploadContacts(Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;)V

    .line 683
    .end local v1    # "uploadParams":Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 684
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 685
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string/jumbo v2, "pending_upload"

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->saveBoolean(ZLjava/lang/String;)V

    .line 687
    :cond_2
    return-void
.end method

.method private onXDMPushNotificationReceived(Lcom/sec/internal/ims/scab/XDMPushNotification;)V
    .locals 3
    .param p1, "notification"    # Lcom/sec/internal/ims/scab/XDMPushNotification;

    .line 577
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onXDMPushNotificationReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    if-eqz p1, :cond_5

    iget-object v0, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mMSISDN:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->isValidDownloadCondition(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 579
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$XDMPushNotification$XDMAction:[I

    iget-object v1, p1, Lcom/sec/internal/ims/scab/XDMPushNotification;->mAction:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 593
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadDeleteContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V

    .line 594
    goto :goto_0

    .line 590
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadModifyContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V

    .line 591
    goto :goto_0

    .line 587
    :cond_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadAddContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V

    .line 588
    goto :goto_0

    .line 584
    :cond_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContactsFromPushNotification(Lcom/sec/internal/ims/scab/XDMPushNotification;)V

    .line 585
    goto :goto_0

    .line 581
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown XDM action, skip."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    :cond_5
    :goto_0
    return-void
.end method

.method private performDownload(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "isReady"    # Z

    .line 549
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "performDownload on line "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", isReady:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    const/4 v0, -0x1

    const/4 v1, 0x5

    invoke-virtual {p0, v1, p2, v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 551
    return-void
.end method

.method private postProcessXDMResponseError(Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V
    .locals 9
    .param p1, "strategy"    # Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .param p2, "errorCode"    # I
    .param p3, "retryAfterSeconds"    # J
    .param p5, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .param p6, "requestId"    # I

    .line 1341
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$8;->$SwitchMap$com$sec$internal$ims$scab$CABServiceModule$RetryStrategy:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string/jumbo v1, "postProcessXDMResponseError(): no <retry-after> in response, retry immediately."

    const-wide/16 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 1387
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown retry strategy: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 1374
    :pswitch_0
    cmp-long v0, p3, v2

    if-gtz v0, :cond_0

    .line 1375
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1378
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    invoke-direct {p0, p6, p5, v0, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;I)V

    goto/16 :goto_0

    .line 1379
    :cond_0
    cmp-long v0, p3, v2

    if-lez v0, :cond_3

    .line 1381
    sget-object v4, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETYR_AFTER_WITH_NEW_DNS_ELSE_RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    const/4 v5, 0x1

    move-object v1, p0

    move v2, p6

    move-object v3, p5

    move-wide v6, p3

    move v8, p2

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/scab/CABServiceModule;->retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;ZJI)V

    goto :goto_0

    .line 1371
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    invoke-direct {p0, p6, p5, v0, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;I)V

    .line 1372
    goto :goto_0

    .line 1360
    :pswitch_2
    cmp-long v0, p3, v2

    if-gtz v0, :cond_1

    .line 1361
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1364
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    invoke-direct {p0, p6, p5, v0, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;I)V

    goto :goto_0

    .line 1365
    :cond_1
    cmp-long v0, p3, v2

    if-lez v0, :cond_3

    .line 1366
    move-object v0, p0

    move v1, p6

    move-wide v2, p3

    move-object v4, p5

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABServiceModule;->retryOperation(IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    goto :goto_0

    .line 1357
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    invoke-direct {p0, p6, v0, v1, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;I)V

    .line 1358
    goto :goto_0

    .line 1354
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    invoke-direct {p0, p6, p5, v0, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;I)V

    .line 1355
    goto :goto_0

    .line 1343
    :pswitch_5
    invoke-direct {p0, p5, p6}, Lcom/sec/internal/ims/scab/CABServiceModule;->notifyClientFailed(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 1344
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-ne p5, v0, :cond_2

    .line 1345
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p6}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequestRowId(I)J

    move-result-wide v0

    .line 1346
    .local v0, "reqRowId":J
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateBusinessRequestStatus(JI)V

    .line 1347
    .end local v0    # "reqRowId":J
    goto :goto_0

    .line 1349
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p6}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanConsumerRequest(I)V

    .line 1350
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    .line 1352
    nop

    .line 1390
    :cond_3
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private processConsumerRequest(Lcom/sec/internal/ims/scab/CABConsumerRequest;)V
    .locals 1
    .param p1, "request"    # Lcom/sec/internal/ims/scab/CABConsumerRequest;

    .line 1181
    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 1182
    return-void
.end method

.method private processDownloadRequestsInFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/scab/CABBusinessRequest;

    .line 565
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "processDownloadRequestsInFailedHistory : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    iget v0, p1, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMAction:I

    .line 567
    .local v0, "xdmAction":I
    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 568
    const/16 v1, 0x20

    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 569
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 570
    const/16 v1, 0x1e

    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 571
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 572
    const/16 v1, 0x1f

    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 574
    :cond_2
    :goto_0
    return-void
.end method

.method private processNextPendingConsumerRequest()V
    .locals 3

    .line 1172
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getNextPendingConsumerRequest()Lcom/sec/internal/ims/scab/CABConsumerRequest;

    move-result-object v0

    .line 1173
    .local v0, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    if-eqz v0, :cond_0

    .line 1174
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onProcessConsumerRequest(Lcom/sec/internal/ims/scab/CABConsumerRequest;)V

    goto :goto_0

    .line 1176
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no more pending request"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1178
    :goto_0
    return-void
.end method

.method private processPendingRequests(Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;)V
    .locals 3
    .param p1, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p2, "clientReqUid"    # Ljava/lang/String;

    .line 1266
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "processPendingRequests: action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", etag: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1267
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->syncingInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1268
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "processPendingRequests: syncing in progress, defer new request."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1269
    return-void

    .line 1271
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getPendingConsumerRequest(Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABConsumerRequest;

    move-result-object v0

    .line 1272
    .local v0, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    if-nez v0, :cond_1

    .line 1273
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no more request"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1274
    return-void

    .line 1276
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onProcessConsumerRequest(Lcom/sec/internal/ims/scab/CABConsumerRequest;)V

    .line 1277
    return-void
.end method

.method private readUploadContacts(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;"
        }
    .end annotation

    .line 1425
    .local p1, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "readUploadContacts, ranges: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1426
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1427
    .local v0, "uploadContacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    .line 1428
    .local v2, "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContactsDbReader:Lcom/sec/internal/ims/scab/CABContactsDbReader;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->readContacts(Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;)Ljava/util/List;

    move-result-object v3

    .line 1429
    .local v3, "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    if-eqz v3, :cond_0

    .line 1430
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1432
    .end local v2    # "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    .end local v3    # "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    :cond_0
    goto :goto_0

    .line 1434
    :cond_1
    return-object v0
.end method

.method private registerAccountEmailObserver()V
    .locals 4

    .line 316
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerAccountEmailObserver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    sget-object v0, Lcom/sec/vsim/contracts/NSDSContract;->AUTHORITY_URI:Landroid/net/Uri;

    const-string v1, "accounts"

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 318
    const-string v1, "is_active"

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .line 319
    .local v0, "queryUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmailObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 321
    return-void
.end method

.method private registerConsumerContactsDeleteAllReceiver()V
    .locals 3

    .line 340
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerConsumerContactsDeleteAllReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 342
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.jansksy.cab.action.CONSUMER_CONTACTS_DELETE_ALL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 343
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mCABDeleteReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 344
    return-void
.end method

.method private registerJanskyLoginIntentReceiver()V
    .locals 3

    .line 324
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerJanskyLoginIntentReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 326
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 327
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 328
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyLoginReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 329
    return-void
.end method

.method private registerNSDSIntentReceiver()V
    .locals 3

    .line 332
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerNSDSIntentReceiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 334
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.nsds.action.RECIEVED_PUSH_NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 335
    const-string v1, "com.samsung.nsds.action.SIT_REFRESHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 336
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 337
    return-void
.end method

.method private registerSetPrimarySwitchObserver()V
    .locals 5

    .line 290
    iget-wide v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 291
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerSetPrimarySwitchObserver() deviceId is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    return-void

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    if-ne v0, v1, :cond_1

    .line 296
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerSetPrimarySwitchObserver() jansky set up not completed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    return-void

    .line 300
    :cond_1
    iget-wide v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-static {v0, v1}, Lcom/sec/vsim/contracts/NSDSContract$Devices;->buildSetPrimaryUri(J)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 302
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    sget-object v2, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    if-ne v1, v2, :cond_2

    const-string v1, "1"

    goto :goto_0

    :cond_2
    const-string v1, "0"

    .line 301
    :goto_0
    const-string v2, "is_primary"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 302
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .line 303
    .local v0, "queryUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mSetPrimarySwitchObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 305
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "registerSetPrimarySwitchObserver deviceId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    return-void
.end method

.method private retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;I)V
    .locals 8
    .param p1, "requestId"    # I
    .param p2, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .param p3, "strategy"    # Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .param p4, "errorCode"    # I

    .line 1280
    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/sec/internal/ims/scab/CABServiceModule;->retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;ZJI)V

    .line 1281
    return-void
.end method

.method private retry(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;ZJI)V
    .locals 16
    .param p1, "requestId"    # I
    .param p2, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .param p3, "strategy"    # Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;
    .param p4, "delay"    # Z
    .param p5, "retryAfterSeconds"    # J
    .param p7, "errorCode"    # I

    .line 1285
    move-object/from16 v11, p0

    move/from16 v12, p1

    move-object/from16 v0, p2

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "retry"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1286
    iget-object v1, v11, Lcom/sec/internal/ims/scab/CABServiceModule;->mUploadRetryCount:Landroid/util/SparseArray;

    .line 1288
    .local v1, "retryCount":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    const-wide/16 v2, -0x1

    .line 1289
    .local v2, "reqRowId":J
    sget-object v4, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-ne v0, v4, :cond_1

    .line 1290
    iget-object v1, v11, Lcom/sec/internal/ims/scab/CABServiceModule;->mDownloadRetryCount:Landroid/util/SparseArray;

    .line 1291
    iget-object v4, v11, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v4, v12}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequest(I)Lcom/sec/internal/ims/scab/CABBusinessRequest;

    move-result-object v4

    .line 1292
    .local v4, "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    if-eqz v4, :cond_0

    .line 1294
    iget-wide v2, v4, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRowId:J

    move-object v13, v1

    move-wide v14, v2

    goto :goto_0

    .line 1292
    :cond_0
    move-object v13, v1

    move-wide v14, v2

    goto :goto_0

    .line 1289
    .end local v4    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    :cond_1
    move-object v13, v1

    move-wide v14, v2

    .line 1298
    .end local v1    # "retryCount":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .end local v2    # "reqRowId":J
    .local v13, "retryCount":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/SparseIntArray;>;"
    .local v14, "reqRowId":J
    :goto_0
    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    const/4 v2, 0x0

    if-gez v1, :cond_2

    .line 1299
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    .line 1300
    .local v1, "array":Landroid/util/SparseIntArray;
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->ordinal()I

    move-result v3

    invoke-virtual {v1, v3, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 1301
    invoke-virtual {v13, v12, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 1304
    .end local v1    # "array":Landroid/util/SparseIntArray;
    :cond_2
    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseIntArray;

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->ordinal()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v1

    if-gtz v1, :cond_5

    .line 1305
    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseIntArray;

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->ordinal()I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 1306
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->RETRY_WITH_FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;

    move-object/from16 v10, p3

    if-ne v10, v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->FULL_PUT:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    move-object v4, v1

    goto :goto_1

    .line 1307
    :cond_3
    move-object v4, v0

    :goto_1
    nop

    .line 1308
    .end local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .local v4, "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    if-eqz p4, :cond_4

    .line 1309
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p5

    move/from16 v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABServiceModule;->retryOperation(IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    goto :goto_2

    .line 1311
    :cond_4
    const-wide/16 v7, 0x0

    move-object/from16 v5, p0

    move/from16 v6, p1

    move-object v9, v4

    move/from16 v10, p7

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/scab/CABServiceModule;->retryOperation(IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 1331
    :goto_2
    move-object v0, v4

    goto :goto_3

    .line 1314
    .end local v4    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .restart local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "already retried."

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1315
    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 1316
    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseIntArray;

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/scab/CABServiceModule$RetryStrategy;->ordinal()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1317
    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-gtz v1, :cond_6

    .line 1318
    invoke-virtual {v13, v12}, Landroid/util/SparseArray;->delete(I)V

    .line 1321
    :cond_6
    invoke-direct {v11, v0, v12}, Lcom/sec/internal/ims/scab/CABServiceModule;->notifyClientFailed(Lcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V

    .line 1322
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-ne v0, v1, :cond_7

    .line 1323
    iget-object v1, v11, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v1, v14, v15, v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateBusinessRequestStatus(JI)V

    goto :goto_3

    .line 1326
    :cond_7
    iget-object v1, v11, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v1, v12}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanConsumerRequest(I)V

    .line 1327
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->processNextPendingConsumerRequest()V

    .line 1331
    .end local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .local v0, "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :goto_3
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->GET:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-ne v0, v1, :cond_8

    .line 1332
    iput-object v13, v11, Lcom/sec/internal/ims/scab/CABServiceModule;->mDownloadRetryCount:Landroid/util/SparseArray;

    goto :goto_4

    .line 1334
    :cond_8
    iput-object v13, v11, Lcom/sec/internal/ims/scab/CABServiceModule;->mUploadRetryCount:Landroid/util/SparseArray;

    .line 1336
    :goto_4
    return-void
.end method

.method private retryOperation(IJLcom/sec/internal/ims/scab/CABServiceModule$Operation;I)V
    .locals 3
    .param p1, "reqId"    # I
    .param p2, "delayMilliSeconds"    # J
    .param p4, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    .param p5, "statusCode"    # I

    .line 1115
    invoke-virtual {p4}, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->ordinal()I

    move-result v0

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xf

    invoke-virtual {p0, v2, p1, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, p2, p3}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1117
    return-void
.end method

.method private saveBoolean(ZLjava/lang/String;)V
    .locals 5
    .param p1, "value"    # Z
    .param p2, "key"    # Ljava/lang/String;

    .line 1488
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    const-string v1, "cab_preference"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1489
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1490
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1491
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "save Boolean "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1492
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1493
    return-void
.end method

.method private saveString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;

    .line 1473
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mContext:Landroid/content/Context;

    const-string v1, "cab_preference"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1474
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1475
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1476
    sget-object v2, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "save String "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1477
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1478
    return-void
.end method

.method private setupConfiguration()V
    .locals 3

    .line 156
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "setupConfiguration"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->loadUUID()V

    .line 158
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->loadMsisdnBanMap()V

    .line 159
    const-string v0, "etag"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 160
    const-string/jumbo v0, "pending_upload"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    .line 162
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getLocalDeviceID()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    .line 163
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    iget-wide v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceId:J

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getIsDevicePrimary(J)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mDeviceRole:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    .line 164
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getAccountEmail()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mAccountEmail:Ljava/lang/String;

    .line 165
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getNativeLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mNativeLine:Ljava/lang/String;

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABXdmManager;->init()V

    .line 167
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mJanskyDb:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getWsgBaserUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABXdmManager;->populateWsgRequestUrl(Ljava/lang/String;)V

    .line 169
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->registerNSDSIntentReceiver()V

    .line 170
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->registerSetPrimarySwitchObserver()V

    .line 171
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->registerConsumerContactsDeleteAllReceiver()V

    .line 172
    return-void
.end method


# virtual methods
.method public addNewContacts(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 485
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "addNewContacts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 487
    return-void
.end method

.method public bufferDBReadResult(JZ)V
    .locals 3
    .param p1, "notifyRowId"    # J
    .param p3, "isSuccess"    # Z

    .line 513
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBufferDBReadResult: notifyId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", isSuccess="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    new-instance v0, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;-><init>(JZ)V

    const/16 v1, 0x28

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 517
    return-void
.end method

.method public deleteContacts(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 495
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteContacts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    const/4 v0, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 497
    return-void
.end method

.method public disableService()V
    .locals 2

    .line 475
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "disableService"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mServiceEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 477
    return-void
.end method

.method public enableService()V
    .locals 2

    .line 470
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "enableService"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mServiceEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 472
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 367
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 368
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: msg "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x28

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    .line 453
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContactsFromFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V

    .line 454
    goto/16 :goto_0

    .line 459
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadAddModifyContactsFromFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V

    .line 460
    goto/16 :goto_0

    .line 456
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/scab/CABBusinessRequest;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadAddModifyContactsFromFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V

    .line 457
    goto/16 :goto_0

    .line 449
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/scab/XDMPushNotification;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onXDMPushNotificationReceived(Lcom/sec/internal/ims/scab/XDMPushNotification;)V

    .line 450
    goto/16 :goto_0

    .line 446
    :pswitch_4
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDeleteAllConsumerContactsCompleted(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V

    .line 447
    goto/16 :goto_0

    .line 411
    :pswitch_5
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDeleteAllConsumerContacts()V

    .line 412
    goto/16 :goto_0

    .line 378
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/scab/CABConsumerRequest;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onProcessConsumerRequest(Lcom/sec/internal/ims/scab/CABConsumerRequest;)V

    .line 379
    goto/16 :goto_0

    .line 398
    :pswitch_7
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onPrimaryAccountChecking()V

    .line 399
    goto/16 :goto_0

    .line 372
    :pswitch_8
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget v1, p1, Landroid/os/Message;->arg2:I

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->onRetryOperation(III)V

    .line 373
    goto/16 :goto_0

    .line 408
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onGetBanDone(Ljava/util/List;I)V

    .line 409
    goto/16 :goto_0

    .line 405
    :pswitch_a
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABXdmManager;->getBanInfo(Lcom/sec/internal/ims/xdm/event/XdmGetBanParams;)V

    .line 406
    goto/16 :goto_0

    .line 435
    :pswitch_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 436
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_0

    .line 437
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;

    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    .line 438
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 437
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContactsReceived(Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;I)V

    goto/16 :goto_0

    .line 440
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "EVT_CONTACT_DOWNLOAD_NOTIFY: exception exists"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    goto/16 :goto_0

    .line 432
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadConsumerCompleted(Lcom/sec/internal/ims/xdm/event/XdmResponse;I)V

    .line 433
    goto/16 :goto_0

    .line 429
    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadBusinessCompleted(Lcom/sec/internal/ims/xdm/event/XdmResponse;I)V

    .line 430
    goto :goto_0

    .line 425
    :pswitch_e
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDeleteCompleted(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V

    .line 426
    goto :goto_0

    .line 422
    :pswitch_f
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onModifyComplete(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V

    .line 423
    goto :goto_0

    .line 419
    :pswitch_10
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onAddNewContactsComplete(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V

    .line 420
    goto :goto_0

    .line 416
    :pswitch_11
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmResponse;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onUploadComplete(ILcom/sec/internal/ims/xdm/event/XdmResponse;)V

    .line 417
    goto :goto_0

    .line 395
    :pswitch_12
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDownloadContactsFromClient(Ljava/lang/String;I)V

    .line 396
    goto :goto_0

    .line 392
    :pswitch_13
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onDeleteContacts(Ljava/util/List;)V

    .line 393
    goto :goto_0

    .line 389
    :pswitch_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onModifyContacts(Ljava/util/List;)V

    .line 390
    goto :goto_0

    .line 386
    :pswitch_15
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onAddNewContacts(Ljava/util/List;)V

    .line 387
    goto :goto_0

    .line 401
    :pswitch_16
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mEtag:Ljava/lang/String;

    .line 402
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mXdmHandler:Lcom/sec/internal/ims/scab/CABXdmManager;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/scab/CABXdmManager;->uploadContacts(Lcom/sec/internal/ims/xdm/event/XdmUploadContactsParams;)V

    .line 403
    goto :goto_0

    .line 383
    :pswitch_17
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onUploadContacts(Ljava/util/List;)V

    .line 384
    goto :goto_0

    .line 375
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->onBufferDBReadResult(Lcom/sec/internal/ims/scab/CABServiceModule$BusinessContactsReadResult;)V

    .line 376
    nop

    .line 464
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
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
    .packed-switch 0x1e
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public declared-synchronized isPendingUpload()Z
    .locals 4

    monitor-enter p0

    .line 500
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    const-string/jumbo v0, "pending_upload"

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0

    .line 502
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABServiceModule;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mPendingUploadConsumerContactsExisted:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    :goto_0
    nop

    .line 503
    .local v0, "pending":Z
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isPendingUpload "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 504
    monitor-exit p0

    return v0

    .line 499
    .end local v0    # "pending":Z
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public modifyContacts(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 490
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "modifyContacts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 492
    return-void
.end method

.method public onBusinessLineSyncStatusChanged(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "isReady"    # Z

    .line 508
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBusinessLineSyncStatusChanged "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/scab/CABServiceModule;->performDownload(Ljava/lang/String;Z)V

    .line 510
    return-void
.end method

.method public processDownloadRequestsInFailedHistory(Ljava/lang/String;)V
    .locals 4
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 554
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "processDownloadRequestsInFailedHistory : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABServiceModule;->mBufferDb:Lcom/sec/internal/ims/scab/CABBufferDBAccessor;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getUndownloadedContactsRequests(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v0

    .line 557
    .local v0, "requests":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/scab/CABBusinessRequest;>;"
    sget-object v1, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "got requests: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 559
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/scab/CABBusinessRequest;

    .line 560
    .local v2, "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/scab/CABServiceModule;->processDownloadRequestsInFailedHistory(Lcom/sec/internal/ims/scab/CABBusinessRequest;)V

    .line 558
    .end local v2    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 562
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method public uploadContacts(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 480
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/scab/CABServiceModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "uploadContacts"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/scab/CABServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 482
    return-void
.end method
