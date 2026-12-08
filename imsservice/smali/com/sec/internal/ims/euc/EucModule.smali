.class public Lcom/sec/internal/ims/euc/EucModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "EucModule.java"


# static fields
.field private static final DEFAULT_EUC_PHONE_ID:I

.field public static final EVENT_AUTOCONF_USER_CONSENT:I = 0x7

.field private static final EVENT_CONFIGURED:I = 0xf

.field private static final EVENT_DDS_CHANGED:I = 0x17

.field private static final EVENT_DEREGISTERED:I = 0x11

.field private static final EVENT_INCOMING_ACK_MESSAGE:I = 0x4

.field private static final EVENT_INCOMING_NOTIFICATION_MESSAGE:I = 0x3

.field private static final EVENT_INCOMING_PERSISTENT_MESSAGE:I = 0x1

.field private static final EVENT_INCOMING_SYSTEM_MESSAGE:I = 0x5

.field private static final EVENT_INCOMING_VOLATILE_MESSAGE:I = 0x2

.field private static final EVENT_INIT:I = 0xb

.field private static final EVENT_RECONFIGURATION_RESPONSE:I = 0x6

.field private static final EVENT_REGISTERED:I = 0x10

.field private static final EVENT_SERVICE_SWITCHED:I = 0xe

.field private static final EVENT_SIM_READY:I = 0x15

.field private static final EVENT_SIM_REFRESH:I = 0x16

.field private static final EVENT_START:I = 0xc

.field private static final EVENT_STOP:I = 0xd

.field private static final EXPECTED_NUMBER_OF_SIM_SLOTS:I = 0x2

.field private static final LOG_STRING_OWN_IDENTITY:Ljava/lang/String; = ", ownIdentity = "

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final LOG_TEST_REQUEST_FAILURE:Ljava/lang/String; = "Failure, test request is invalid, skipping "

.field private static final sRequiredServices:[Ljava/lang/String;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDeviceLocale:Lcom/sec/internal/ims/euc/locale/IDeviceLocale;

.field private final mDisplayManager:Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;

.field private final mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

.field private final mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

.field private mEucPhoneId:I

.field private final mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

.field private final mEucServiceSwitches:Landroid/util/SparseBooleanArray;

.field private final mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

.field private mLanguageCode:Ljava/lang/String;

.field private final mLoadedEucrs:Landroid/util/SparseBooleanArray;

.field private final mNotificationWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

.field private final mOwnIdentitiesCache:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mPersistentWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

.field private mServiceModuleBaseStartCalled:Z

.field private final mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

.field private mStartInternalCalled:Z

.field private final mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

.field private final mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

.field private final mUserConsentPersistenceNotifier:Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

.field private final mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 87
    const-class v0, Lcom/sec/internal/ims/euc/EucModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    .line 91
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    sput v0, Lcom/sec/internal/ims/euc/EucModule;->DEFAULT_EUC_PHONE_ID:I

    .line 117
    const-string v0, "euc"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/euc/EucModule;->sRequiredServices:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 10
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 157
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Looper;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 158
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mContext:Landroid/content/Context;

    .line 159
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v7

    .line 160
    .local v7, "handlerFactory":Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;
    const/4 v0, 0x1

    const/4 v8, 0x0

    if-eqz v7, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    const-string v2, "Could not obtain handler factory!"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 161
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    .line 162
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    if-eqz v1, :cond_1

    move v1, v0

    goto :goto_1

    :cond_1
    move v1, v8

    :goto_1
    const-string v2, "Could not obtain Ims service stub!"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 164
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getEucHandler()Lcom/sec/internal/ims/imsservice/handler/EucHandler;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    .line 165
    new-instance v1, Lcom/sec/internal/ims/euc/EucFactory;

    invoke-direct {v1}, Lcom/sec/internal/ims/euc/EucFactory;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    .line 166
    new-instance v1, Lcom/sec/internal/ims/euc/test/EucTestEventsFactory;

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/euc/test/EucTestEventsFactory;-><init>(Lcom/sec/internal/ims/euc/IEucFactory;)V

    iput-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    .line 167
    invoke-static {}, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->getInstance()Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mUserConsentPersistenceNotifier:Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

    .line 168
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mUserConsentPersistenceNotifier:Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move v0, v8

    :goto_2
    const-string v1, "Could not obtain User Consent persistence notifier!"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 170
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceNotifier;

    new-instance v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/euc/IEucFactory;)V

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mUserConsentPersistenceNotifier:Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceNotifier;-><init>(Lcom/sec/internal/ims/euc/persistence/EucPersistence;Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    .line 172
    new-instance v0, Lcom/sec/internal/ims/euc/dialog/EucDisplayManager;

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/sec/internal/ims/euc/dialog/EucDisplayManager;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mDisplayManager:Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;

    .line 173
    const-string v0, "def"

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mLanguageCode:Ljava/lang/String;

    .line 174
    new-instance v0, Lcom/sec/internal/ims/euc/locale/DeviceLocale;

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/sec/internal/ims/euc/locale/DeviceLocale;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mDeviceLocale:Lcom/sec/internal/ims/euc/locale/IDeviceLocale;

    .line 175
    new-instance v0, Lcom/sec/internal/ims/euc/snf/EucStoreAndForward;

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    invoke-direct {v0, v1, p1}, Lcom/sec/internal/ims/euc/snf/EucStoreAndForward;-><init>(Lcom/sec/internal/ims/euc/IEucServiceInterface;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    .line 176
    new-instance v0, Lcom/sec/internal/ims/euc/workflow/PersistentEucWorkflow;

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mDisplayManager:Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;

    iget-object v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    iget-object v4, p0, Lcom/sec/internal/ims/euc/EucModule;->mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/euc/workflow/PersistentEucWorkflow;-><init>(Lcom/sec/internal/ims/euc/persistence/IEucPersistence;Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;Lcom/sec/internal/ims/euc/IEucFactory;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mPersistentWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    .line 178
    new-instance v9, Lcom/sec/internal/ims/euc/workflow/VolatileEucWorkflow;

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    iget-object v4, p0, Lcom/sec/internal/ims/euc/EucModule;->mDisplayManager:Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;

    iget-object v5, p0, Lcom/sec/internal/ims/euc/EucModule;->mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    iget-object v6, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    move-object v0, v9

    move-object v2, p0

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/euc/workflow/VolatileEucWorkflow;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/euc/persistence/IEucPersistence;Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;Lcom/sec/internal/ims/euc/IEucFactory;)V

    iput-object v9, p0, Lcom/sec/internal/ims/euc/EucModule;->mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    .line 180
    new-instance v0, Lcom/sec/internal/ims/euc/workflow/NotificationEucWorkflow;

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mDisplayManager:Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;

    iget-object v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    iget-object v4, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/euc/workflow/NotificationEucWorkflow;-><init>(Lcom/sec/internal/ims/euc/persistence/IEucPersistence;Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;Lcom/sec/internal/ims/euc/IEucFactory;)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mNotificationWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    .line 182
    sget v0, Lcom/sec/internal/ims/euc/EucModule;->DEFAULT_EUC_PHONE_ID:I

    iput v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    .line 183
    iput-boolean v8, p0, Lcom/sec/internal/ims/euc/EucModule;->mServiceModuleBaseStartCalled:Z

    .line 184
    iput-boolean v8, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    .line 185
    new-instance v0, Landroid/util/SparseBooleanArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    .line 186
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0, v1}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    .line 187
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mOwnIdentitiesCache:Landroid/util/SparseArray;

    .line 188
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0, v1}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mLoadedEucrs:Landroid/util/SparseBooleanArray;

    .line 189
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 85
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/locale/IDeviceLocale;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mDeviceLocale:Lcom/sec/internal/ims/euc/locale/IDeviceLocale;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/euc/EucModule;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mLanguageCode:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/euc/EucModule;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/euc/EucModule;
    .param p1, "x1"    # Ljava/lang/String;

    .line 85
    iput-object p1, p0, Lcom/sec/internal/ims/euc/EucModule;->mLanguageCode:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mPersistentWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mNotificationWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    return-object v0
.end method

.method private checkConditionsForInternalStart()Z
    .locals 6

    .line 976
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 977
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isAtLeastOneSimAvailableAndSwitchedOn()Z

    move-result v0

    .local v0, "couldBeStarted":Z
    goto :goto_0

    .line 980
    .end local v0    # "couldBeStarted":Z
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    iget v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-virtual {v0, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    iget v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-virtual {v0, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 984
    .restart local v0    # "couldBeStarted":Z
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkConditionsForInternalStart: mStartInternalCalled="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", couldBeStarted="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 988
    iget-boolean v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-nez v3, :cond_2

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method private checkConditionsForInternalStop()Z
    .locals 6

    .line 994
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 995
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isAtLeastOneSimAvailableAndSwitchedOn()Z

    move-result v0

    xor-int/2addr v0, v2

    .local v0, "couldBeStopped":Z
    goto :goto_1

    .line 997
    .end local v0    # "couldBeStopped":Z
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    iget v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-virtual {v0, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    iget v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-virtual {v0, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v2

    .line 1001
    .restart local v0    # "couldBeStopped":Z
    :goto_1
    sget-object v3, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkConditionsForInternalStop: mStartInternalCalled="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", couldBeStopped="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1005
    iget-boolean v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-eqz v3, :cond_3

    if-eqz v0, :cond_3

    move v1, v2

    :cond_3
    return v1
.end method

.method private discardEucrs(Ljava/lang/String;)V
    .locals 3
    .param p1, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 838
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "discardEucrs, ownIdentity = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 839
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mPersistentWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->discard(Ljava/lang/String;)V

    .line 840
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->discard(Ljava/lang/String;)V

    .line 841
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mNotificationWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->discard(Ljava/lang/String;)V

    .line 842
    return-void
.end method

.method private discardEucrsConditionally(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 814
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "discardEucrsConditionally, phoneId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->getOwnIdentity(I)Ljava/lang/String;

    move-result-object v0

    .line 817
    .local v0, "ownIdentity":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mLoadedEucrs:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    .line 819
    .local v1, "isLoaded":Z
    sget-object v3, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", ownIdentity = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", isLoaded="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 824
    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 825
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->discardEucrs(Ljava/lang/String;)V

    .line 826
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mLoadedEucrs:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 828
    :cond_0
    return-void
.end method

.method private dumpExtras(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 301
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Extras:\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 303
    .local v0, "builder":Ljava/lang/StringBuilder;
    if-eqz p1, :cond_0

    .line 304
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 305
    .local v2, "key":Ljava/lang/String;
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 307
    .local v3, "value":Ljava/lang/Object;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    .end local v2    # "key":Ljava/lang/String;
    .end local v3    # "value":Ljava/lang/Object;
    goto :goto_0

    .line 311
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    return-void
.end method

.method private getEucPhoneId()I
    .locals 4

    .line 1088
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ConfigDualIMS is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    sget v0, Lcom/sec/internal/ims/euc/EucModule;->DEFAULT_EUC_PHONE_ID:I

    .line 1091
    .local v0, "phoneId":I
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    .line 1092
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DSDS_SI_DDS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1093
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v0

    .line 1096
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Euc phoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1098
    return v0
.end method

.method private getOwnIdentity(I)Ljava/lang/String;
    .locals 4
    .param p1, "phoneId"    # I
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 881
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mOwnIdentitiesCache:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 883
    .local v0, "ownIdentity":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 884
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->getOwnIdentityNotCached(I)Ljava/lang/String;

    move-result-object v0

    .line 885
    if-eqz v0, :cond_0

    .line 886
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mOwnIdentitiesCache:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 890
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getOwnIdentity, phoneId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", result="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    return-object v0
.end method

.method private getOwnIdentityNotCached(I)Ljava/lang/String;
    .locals 5
    .param p1, "phoneId"    # I
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 852
    const/4 v0, 0x0

    .line 854
    .local v0, "ownIdentity":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 856
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v1, :cond_0

    .line 857
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v0

    .line 858
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 859
    const/4 v0, 0x0

    goto :goto_0

    .line 862
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getOwnIdentityNotCached, Unable to find sim manager related to phoneId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    :cond_1
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getOwnIdentityNotCached, phoneId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", result = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 869
    return-object v0
.end method

.method private handleConfigured(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 658
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleConfigured, phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mEucPhoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    return-void
.end method

.method private handleDeregistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 5
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 555
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 557
    .local v0, "phoneId":I
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->isEucPhoneId(I)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 574
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleDeregistered, ignoring de-registration for phoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 558
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->sRequiredServices:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    const-string v2, "handleDeregistered, phoneId = "

    if-eqz v1, :cond_3

    .line 559
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->getOwnIdentity(I)Ljava/lang/String;

    move-result-object v1

    .line 561
    .local v1, "ownIdentity":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 562
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;->store(Ljava/lang/String;)V

    goto :goto_1

    .line 564
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not obtain own identity, ignore de-registration for phoneId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    .end local v1    # "ownIdentity":Ljava/lang/String;
    :goto_1
    goto :goto_2

    .line 569
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", no registration for required services = "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->sRequiredServices:[Ljava/lang/String;

    .line 570
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ignore!"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 569
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    :goto_2
    return-void
.end method

.method private handleEucPhoneIdChanged()V
    .locals 5

    .line 754
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleEucPhoneIdChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "Shall not happen!"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 758
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->getEucPhoneId()I

    move-result v0

    .line 760
    .local v0, "newEucPhoneId":I
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->isEucPhoneId(I)Z

    move-result v2

    if-nez v2, :cond_3

    .line 761
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleEucPhoneIdChanged, newEucPhoneId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    iget v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/euc/EucModule;->discardEucrsConditionally(I)V

    .line 766
    iput v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    .line 768
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    iget v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-virtual {v2, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    iget v3, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    .line 769
    invoke-virtual {v2, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 771
    .local v1, "couldBeStarted":Z
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", couldBeStarted="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", mStartInternalCalled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    iget-boolean v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-eqz v2, :cond_1

    if-eqz v1, :cond_1

    .line 776
    iget v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/euc/EucModule;->loadPendingEucrsConditionally(I)V

    goto :goto_1

    .line 777
    :cond_1
    iget-boolean v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-eqz v2, :cond_2

    .line 778
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->stopInternal()V

    goto :goto_1

    .line 779
    :cond_2
    if-eqz v1, :cond_3

    .line 780
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->startInternal()V

    .line 783
    .end local v1    # "couldBeStarted":Z
    :cond_3
    :goto_1
    return-void
.end method

.method private handleEucTestIncomingRequest(ILjava/lang/Object;)V
    .locals 3
    .param p1, "requestId"    # I
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(ITT;)V"
        }
    .end annotation

    .line 293
    .local p2, "request":Ljava/lang/Object;, "TT;"
    if-eqz p2, :cond_0

    .line 294
    new-instance v0, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p2, v1}, Lcom/sec/internal/ims/util/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 296
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failure, test request is invalid, skipping request id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    :goto_0
    return-void
.end method

.method private handleEucTestSendResponse(Landroid/content/Intent;)V
    .locals 9
    .param p1, "intent"    # Landroid/content/Intent;

    .line 262
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;->createEucData(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v0

    .line 264
    .local v0, "data":Lcom/sec/internal/ims/euc/data/IEucData;
    if-eqz v0, :cond_1

    .line 265
    const-string/jumbo v1, "user_pin"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 266
    .local v7, "pin":Ljava/lang/String;
    const/4 v1, 0x0

    const-string/jumbo v2, "user_accept"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/euc/data/EucResponseData$Response;->ACCEPT:Lcom/sec/internal/ims/euc/data/EucResponseData$Response;

    move-object v5, v1

    goto :goto_0

    .line 267
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/euc/data/EucResponseData$Response;->DECLINE:Lcom/sec/internal/ims/euc/data/EucResponseData$Response;

    move-object v5, v1

    :goto_0
    nop

    .line 269
    .local v5, "response":Lcom/sec/internal/ims/euc/data/EucResponseData$Response;
    new-instance v6, Lcom/sec/internal/ims/euc/EucModule$1;

    invoke-direct {v6, p0, v0}, Lcom/sec/internal/ims/euc/EucModule$1;-><init>(Lcom/sec/internal/ims/euc/EucModule;Lcom/sec/internal/ims/euc/data/IEucData;)V

    .line 277
    .local v6, "callback":Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;
    new-instance v8, Lcom/sec/internal/ims/euc/EucModule$2;

    move-object v1, v8

    move-object v2, p0

    move-object v3, v7

    move-object v4, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/euc/EucModule$2;-><init>(Lcom/sec/internal/ims/euc/EucModule;Ljava/lang/String;Lcom/sec/internal/ims/euc/data/IEucData;Lcom/sec/internal/ims/euc/data/EucResponseData$Response;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;)V

    invoke-virtual {p0, v8}, Lcom/sec/internal/ims/euc/EucModule;->post(Ljava/lang/Runnable;)Z

    .line 287
    .end local v5    # "response":Lcom/sec/internal/ims/euc/data/EucResponseData$Response;
    .end local v6    # "callback":Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;
    .end local v7    # "pin":Ljava/lang/String;
    goto :goto_1

    .line 288
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Failure, test request is invalid, skipping com.sec.internal.ims.euc.test.action.SEND_EUCR_RESPONSE"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    :goto_1
    return-void
.end method

.method private handleIncomingAckMessage(Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;)V
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;

    .line 466
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleIncomingAckMessage, id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;->getEucId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/IEucFactory;->createEUC(Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;)Lcom/sec/internal/ims/euc/data/IEucQuery;

    move-result-object v0

    .line 468
    .local v0, "query":Lcom/sec/internal/ims/euc/data/IEucQuery;
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mPersistentWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->handleIncomingEuc(Lcom/sec/internal/ims/euc/data/IEucQuery;)V

    .line 469
    return-void
.end method

.method private handleIncomingAutoconfUserConsent(Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;)V
    .locals 4
    .param p1, "userConsentData"    # Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;

    .line 503
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleIncomingAutoconfUserConsent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-nez v0, :cond_0

    .line 507
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/persistence/IEucPersistence;->open()V
    :try_end_0
    .catch Lcom/sec/internal/ims/euc/persistence/EucPersistenceException; {:try_start_0 .. :try_end_0} :catch_0

    .line 512
    goto :goto_0

    .line 508
    :catch_0
    move-exception v0

    .line 509
    .local v0, "e":Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failure, unable to open persistence: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ". Abandoning configuration consent!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    return-void

    .line 516
    .end local v0    # "e":Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/persistence/IEucPersistence;->insertAutoconfUserConsent(Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;)V
    :try_end_1
    .catch Lcom/sec/internal/ims/euc/persistence/EucPersistenceException; {:try_start_1 .. :try_end_1} :catch_1

    .line 519
    goto :goto_1

    .line 517
    :catch_1
    move-exception v0

    .line 518
    .restart local v0    # "e":Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to store User Consent in persistence: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    .end local v0    # "e":Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
    :goto_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-nez v0, :cond_1

    .line 522
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/persistence/IEucPersistence;->close()V

    .line 524
    :cond_1
    return-void
.end method

.method private handleIncomingNotificationMessage(Lcom/sec/internal/ims/euc/data/resip/IEucNotification;)V
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/euc/data/resip/IEucNotification;

    .line 472
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleIncomingNotificationMessage, id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucNotification;->getEucId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/IEucFactory;->createEUC(Lcom/sec/internal/ims/euc/data/resip/IEucNotification;)Lcom/sec/internal/ims/euc/data/IEucQuery;

    move-result-object v0

    .line 474
    .local v0, "query":Lcom/sec/internal/ims/euc/data/IEucQuery;
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mNotificationWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->handleIncomingEuc(Lcom/sec/internal/ims/euc/data/IEucQuery;)V

    .line 475
    return-void
.end method

.method private handleIncomingPersistentMessage(Lcom/sec/internal/ims/euc/data/resip/IEucRequest;)V
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    .line 454
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleIncomingPersistentMessage, id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucRequest;->getEucId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/IEucFactory;->createEUC(Lcom/sec/internal/ims/euc/data/resip/IEucRequest;)Lcom/sec/internal/ims/euc/data/IEucQuery;

    move-result-object v0

    .line 456
    .local v0, "query":Lcom/sec/internal/ims/euc/data/IEucQuery;
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mPersistentWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->handleIncomingEuc(Lcom/sec/internal/ims/euc/data/IEucQuery;)V

    .line 457
    return-void
.end method

.method private handleIncomingSystemMessage(Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;)V
    .locals 4
    .param p1, "request"    # Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;

    .line 478
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleIncomingSystemMessage, id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;->getEucId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;->getType()Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$EucSystemRequestType;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 478
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;->getMessageData()Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$IEUCMessageData;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;->getType()Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$EucSystemRequestType;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$EucSystemRequestType;->RECONFIGURE:Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$EucSystemRequestType;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest$EucSystemRequestType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 487
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mImsServiceStub:Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 488
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;->getOwnIdentity()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    .line 489
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v3, p1}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 487
    const-string v3, "euc"

    invoke-virtual {v0, v1, v3, v2}, Lcom/sec/internal/ims/config/ConfigModule;->onNewRcsConfigurationNeeded(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 492
    :cond_0
    return-void
.end method

.method private handleIncomingVolatileMessage(Lcom/sec/internal/ims/euc/data/resip/IEucRequest;)V
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    .line 460
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleIncomingVolatileMessage, id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucRequest;->getEucId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/IEucFactory;->createEUC(Lcom/sec/internal/ims/euc/data/resip/IEucRequest;)Lcom/sec/internal/ims/euc/data/IEucQuery;

    move-result-object v0

    .line 462
    .local v0, "query":Lcom/sec/internal/ims/euc/data/IEucQuery;
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->handleIncomingEuc(Lcom/sec/internal/ims/euc/data/IEucQuery;)V

    .line 463
    return-void
.end method

.method private handleInit()V
    .locals 3

    .line 664
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleInit, isMultiSimIms="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 666
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->getEucPhoneId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    .line 667
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->initiateServiceSwitches()V

    .line 668
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->registerForSimEvents()V

    .line 669
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->initiateSimAvailabilityStatuses()V

    .line 670
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->notifyOnInit()V

    .line 671
    return-void
.end method

.method private handleReconfigurationResponse(Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;I)V
    .locals 3
    .param p1, "request"    # Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;
    .param p2, "response"    # I

    .line 495
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleReconfigurationResponse, id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 496
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;->getEucId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ownIdentity="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 497
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;->getOwnIdentity()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", response="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 498
    const/4 v2, 0x1

    if-ne p2, v2, :cond_0

    .line 499
    const-string v2, "accepted"

    goto :goto_0

    :cond_0
    const-string/jumbo v2, "rejected"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 495
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    return-void
.end method

.method private handleRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 5
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 528
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    .line 530
    .local v0, "phoneId":I
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->isEucPhoneId(I)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 548
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleRegistered, ignoring registration for phoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 531
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->sRequiredServices:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    const-string v2, "handleRegistered, phoneId = "

    if-eqz v1, :cond_3

    .line 532
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->getOwnIdentity(I)Ljava/lang/String;

    move-result-object v1

    .line 534
    .local v1, "ownIdentity":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 535
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mStoreAndForward:Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;->forward(Ljava/lang/String;)V

    goto :goto_1

    .line 537
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not obtain own identity, ignore registration for phoneId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    .end local v1    # "ownIdentity":Ljava/lang/String;
    :goto_1
    goto :goto_2

    .line 542
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", no registration for required services = "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->sRequiredServices:[Ljava/lang/String;

    .line 543
    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ignore!"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 542
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    :goto_2
    return-void
.end method

.method private handleServiceSwitched(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 728
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleServiceSwitched, phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->isEucSwitchedOn(I)Z

    move-result v0

    .line 730
    .local v0, "isEucOn":Z
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", isEucOn = "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 732
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 734
    if-eqz v0, :cond_1

    .line 735
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->startConditionally()V

    .line 738
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->isEucPhoneId(I)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-eqz v1, :cond_4

    .line 740
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->loadPendingEucrsConditionally(I)V

    goto :goto_0

    .line 745
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->isEucPhoneId(I)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    iget-boolean v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-eqz v1, :cond_3

    .line 746
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->discardEucrsConditionally(I)V

    .line 749
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->stopConditionally()V

    .line 751
    :cond_4
    :goto_0
    return-void
.end method

.method private handleSimAvailability(IZ)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "isSimAvailable"    # Z

    .line 598
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 600
    if-eqz p2, :cond_0

    .line 601
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->startConditionally()V

    .line 602
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->handleSimAvailable(I)V

    goto :goto_0

    .line 604
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->stopConditionally()V

    .line 607
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mUserConsentPersistenceNotifier:Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->notifyListener(I)V

    .line 608
    return-void
.end method

.method private handleSimAvailable(I)V
    .locals 10
    .param p1, "phoneId"    # I

    .line 612
    const-string v0, "handleSimAvailable"

    .line 613
    .local v0, "LOG_MSG_METHOD":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ", phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 615
    .local v1, "LOG_MSG_PHONE_ID":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleSimAvailable"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->getOwnIdentity(I)Ljava/lang/String;

    move-result-object v3

    .line 620
    .local v3, "oldOwnIdentity":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->invalidateOwnIdentity(I)V

    .line 622
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->getOwnIdentity(I)Ljava/lang/String;

    move-result-object v4

    .line 624
    .local v4, "newOwnIdentity":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", oldOwnIdentity = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ", newOwnIdentity = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    sget-object v6, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleSimAvailable, mStartInternalCalled = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    iget-boolean v6, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-eqz v6, :cond_2

    .line 632
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 633
    iget-object v6, p0, Lcom/sec/internal/ims/euc/EucModule;->mLoadedEucrs:Landroid/util/SparseBooleanArray;

    invoke-virtual {v6, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v6

    .line 634
    .local v6, "areLoaded":Z
    sget-object v7, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleSimAvailable, EUCRs areLoaded = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", ownIdentity = "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 638
    if-eqz v6, :cond_0

    if-eqz v3, :cond_0

    .line 639
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/euc/EucModule;->discardEucrs(Ljava/lang/String;)V

    .line 640
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mLoadedEucrs:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 646
    .end local v6    # "areLoaded":Z
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v2

    .line 647
    .local v2, "isSwitchedOn":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v6

    .line 648
    .local v6, "isMultiSim":Z
    sget-object v7, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", isSwitchedOn = "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isMultiSim = "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 651
    if-eqz v2, :cond_2

    if-nez v6, :cond_1

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->isEucPhoneId(I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 652
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->loadPendingEucrsConditionally(I)V

    .line 655
    .end local v2    # "isSwitchedOn":Z
    .end local v6    # "isMultiSim":Z
    :cond_2
    return-void
.end method

.method private handleSimReady(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 5
    .param p1, "sm"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 580
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 581
    .local v0, "phoneId":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v1

    .line 583
    .local v1, "isSimAvailable":Z
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleSimReady, phoneId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", isSimAvailable = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleSimAvailability(IZ)V

    .line 586
    return-void
.end method

.method private handleSimRefresh(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 5
    .param p1, "sm"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 589
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 590
    .local v0, "phoneId":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v1

    .line 592
    .local v1, "isSimAvailable":Z
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleSimRefresh, phoneId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", isSimAvailable = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleSimAvailability(IZ)V

    .line 595
    return-void
.end method

.method private handleStart()V
    .locals 3

    .line 703
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleStart"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mServiceModuleBaseStartCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "Shall not happen! Something wrong with IMS framework lifecycle, Euc module already started!"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 708
    iput-boolean v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mServiceModuleBaseStartCalled:Z

    .line 710
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->startConditionally()V

    .line 711
    return-void
.end method

.method private handleStop()V
    .locals 2

    .line 717
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleStop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mServiceModuleBaseStartCalled:Z

    const-string v1, "Shall not happen! Something wrong with IMS framework lifecycle, Euc module already stopped!"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 722
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mServiceModuleBaseStartCalled:Z

    .line 724
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->stopOnServiceModuleBaseStop()V

    .line 725
    return-void
.end method

.method private initiateServiceSwitches()V
    .locals 3

    .line 1102
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initiateServiceSwitches"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1104
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1105
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->isEucSwitchedOn(I)Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 1104
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1107
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private initiateSimAvailabilityStatuses()V
    .locals 8

    .line 1110
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initiateSimAvailabilityStatuses"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1112
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 1114
    .local v0, "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 1115
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    .line 1116
    .local v3, "phoneId":I
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v4

    .line 1117
    .local v4, "isSimAvailable":Z
    sget-object v5, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "slot="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", isSimAvailable="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1118
    iget-object v5, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    invoke-virtual {v5, v3, v4}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 1119
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v3    # "phoneId":I
    .end local v4    # "isSimAvailable":Z
    goto :goto_0

    .line 1120
    :cond_0
    return-void
.end method

.method private invalidateOwnIdentities()V
    .locals 2

    .line 901
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "invalidateOwnIdentities"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mOwnIdentitiesCache:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 903
    return-void
.end method

.method private invalidateOwnIdentity(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 896
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalidateOwnIdentity, phoneId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 897
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mOwnIdentitiesCache:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 898
    return-void
.end method

.method private isAtLeastOneSimAvailableAndSwitchedOn()Z
    .locals 2

    .line 964
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 965
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 966
    const/4 v1, 0x1

    return v1

    .line 964
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 970
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private isEucPhoneId(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 960
    iget v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isEucSwitchedOn(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 786
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mContext:Landroid/content/Context;

    .line 787
    invoke-virtual {p0}, Lcom/sec/internal/ims/euc/EucModule;->getServicesRequiring()[Ljava/lang/String;

    move-result-object v1

    .line 786
    invoke-static {v0, v1, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;[Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v0

    .line 788
    .local v0, "switchStatus":Landroid/content/ContentValues;
    const-string v1, "euc"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 789
    .local v1, "eucSwitchStatus":Ljava/lang/Integer;
    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 791
    .local v2, "isOn":Z
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Euc switch = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " for phoneId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    return v2
.end method

.method private isMultiSim()Z
    .locals 2

    .line 954
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    .line 956
    .local v0, "config":Ljava/lang/String;
    const-string v1, "SINGLE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "DSDS_SI_DDS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private loadPendingEucrs(Ljava/lang/String;)V
    .locals 3
    .param p1, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 831
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadPendingEucrs, ownIdentity = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 832
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mPersistentWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->load(Ljava/lang/String;)V

    .line 833
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->load(Ljava/lang/String;)V

    .line 834
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mNotificationWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->load(Ljava/lang/String;)V

    .line 835
    return-void
.end method

.method private loadPendingEucrsConditionally(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 797
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadPendingEucrsConditionally, phoneId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->getOwnIdentity(I)Ljava/lang/String;

    move-result-object v0

    .line 800
    .local v0, "ownIdentity":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mLoadedEucrs:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    .line 802
    .local v1, "isLoaded":Z
    sget-object v3, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", ownIdentity = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", isLoaded="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    if-eqz v0, :cond_0

    if-nez v1, :cond_0

    .line 808
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->loadPendingEucrs(Ljava/lang/String;)V

    .line 809
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mLoadedEucrs:Landroid/util/SparseBooleanArray;

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 811
    :cond_0
    return-void
.end method

.method private notifyOnInit()V
    .locals 2

    .line 1125
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyOnInit"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1127
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1128
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mUserConsentPersistenceNotifier:Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/euc/persistence/UserConsentPersistenceNotifier;->notifyListener(I)V

    .line 1127
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1130
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method private performShutdownDeregistrations()V
    .locals 2

    .line 938
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "performShutdownDeregistrations"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 941
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->unregisterForPersistentMessage(Landroid/os/Handler;)V

    .line 942
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->unregisterForVolatileMessage(Landroid/os/Handler;)V

    .line 943
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->unregisterForAckMessage(Landroid/os/Handler;)V

    .line 944
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->unregisterForNotificationMessage(Landroid/os/Handler;)V

    .line 945
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->unregisterForSystemMessage(Landroid/os/Handler;)V

    .line 948
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->stop()V

    .line 949
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mDeviceLocale:Lcom/sec/internal/ims/euc/locale/IDeviceLocale;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/locale/IDeviceLocale;->stop()V

    .line 950
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mDisplayManager:Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;->stop()V

    .line 951
    return-void
.end method

.method private performStartupRegistrations()V
    .locals 3

    .line 906
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "performStartupRegistrations"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 909
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->registerForPersistentMessage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 910
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    const/4 v2, 0x2

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->registerForVolatileMessage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 911
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    const/4 v2, 0x4

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->registerForAckMessage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 912
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    const/4 v2, 0x3

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->registerForNotificationMessage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 914
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucService:Lcom/sec/internal/ims/euc/IEucServiceInterface;

    const/4 v2, 0x5

    invoke-interface {v0, p0, v2, v1}, Lcom/sec/internal/ims/euc/IEucServiceInterface;->registerForSystemMessage(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 917
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mVolatileWorkflow:Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->start()V

    .line 918
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mDeviceLocale:Lcom/sec/internal/ims/euc/locale/IDeviceLocale;

    new-instance v1, Lcom/sec/internal/ims/euc/EucModule$3;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/euc/EucModule$3;-><init>(Lcom/sec/internal/ims/euc/EucModule;)V

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/euc/locale/IDeviceLocale;->start(Lcom/sec/internal/ims/euc/locale/IDeviceLocale$IDeviceLocaleListener;)V

    .line 934
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mDisplayManager:Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/dialog/IEucDisplayManager;->start()V

    .line 935
    return-void
.end method

.method private registerForSimEvents()V
    .locals 4

    .line 674
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    .line 676
    .local v0, "phoneCount":I
    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DSDS_SI_DDS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 677
    const/16 v1, 0x17

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->registerForDDSChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 680
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v1

    .line 682
    .local v1, "simManagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 683
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/euc/EucModule;->registerForSimReady(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 684
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/euc/EucModule;->registerForSimRefresh(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 685
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 686
    :cond_1
    return-void
.end method

.method private registerForSimReady(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 3
    .param p1, "sm"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 689
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerForSimReady, phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    const/16 v0, 0x15

    invoke-virtual {p1, p0, v0, p1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 691
    return-void
.end method

.method private registerForSimRefresh(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 3
    .param p1, "sm"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 694
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "registerForSimRefresh, phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    const/16 v0, 0x16

    invoke-virtual {p1, p0, v0, p1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRefresh(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 696
    invoke-virtual {p1, p0, v0, p1}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRemoved(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 697
    return-void
.end method

.method private startConditionally()V
    .locals 2

    .line 1009
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startConditionally"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1011
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->checkConditionsForInternalStart()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1012
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->startInternal()V

    .line 1014
    :cond_0
    return-void
.end method

.method private startInternal()V
    .locals 4

    .line 1035
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startInternal"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string/jumbo v2, "startInternal was already called!"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1039
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/persistence/IEucPersistence;->open()V
    :try_end_0
    .catch Lcom/sec/internal/ims/euc/persistence/EucPersistenceException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1043
    nop

    .line 1045
    iput-boolean v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    .line 1046
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->performStartupRegistrations()V

    .line 1049
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1050
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1051
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v1

    .line 1052
    .local v1, "phoneId":I
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mSimAvailabilityStatuses:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1053
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->loadPendingEucrsConditionally(I)V

    .line 1050
    .end local v1    # "phoneId":I
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .end local v0    # "i":I
    :cond_1
    goto :goto_1

    .line 1057
    :cond_2
    iget v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->loadPendingEucrsConditionally(I)V

    .line 1059
    :goto_1
    return-void

    .line 1040
    :catch_0
    move-exception v0

    .line 1041
    .local v0, "e":Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failure, unable to open persistence: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ". Cannot start!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    return-void
.end method

.method private stopConditionally()V
    .locals 2

    .line 1017
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopConditionally"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1019
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->checkConditionsForInternalStop()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1020
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->stopInternal()V

    .line 1022
    :cond_0
    return-void
.end method

.method private stopInternal()V
    .locals 3

    .line 1062
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopInternal"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1063
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    const-string/jumbo v1, "startInternal was not yet called!"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 1066
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->isMultiSim()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1067
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1068
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v1

    .line 1069
    .local v1, "phoneId":I
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucServiceSwitches:Landroid/util/SparseBooleanArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseBooleanArray;->valueAt(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1070
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->discardEucrsConditionally(I)V

    .line 1067
    .end local v1    # "phoneId":I
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .end local v0    # "i":I
    :cond_1
    goto :goto_1

    .line 1074
    :cond_2
    iget v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->discardEucrsConditionally(I)V

    .line 1077
    :goto_1
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->performShutdownDeregistrations()V

    .line 1079
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->invalidateOwnIdentities()V

    .line 1080
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mEucPersistence:Lcom/sec/internal/ims/euc/persistence/IEucPersistence;

    invoke-interface {v0}, Lcom/sec/internal/ims/euc/persistence/IEucPersistence;->close()V

    .line 1081
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    .line 1082
    return-void
.end method

.method private stopOnServiceModuleBaseStop()V
    .locals 3

    .line 1025
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "stopOnServiceModuleBaseStop, mStartInternalCalled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1029
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/EucModule;->mStartInternalCalled:Z

    if-eqz v0, :cond_0

    .line 1030
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->stopInternal()V

    .line 1032
    :cond_0
    return-void
.end method


# virtual methods
.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 193
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->sRequiredServices:[Ljava/lang/String;

    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 9
    .param p1, "intent"    # Landroid/content/Intent;

    .line 198
    invoke-virtual {p1}, Landroid/content/Intent;->getCategories()Ljava/util/Set;

    move-result-object v0

    .line 200
    .local v0, "categories":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v1, "com.sec.internal.ims.euc.test.category.ACTION"

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 201
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleIntent, Intent="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->dumpExtras(Landroid/os/Bundle;)V

    .line 204
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 205
    .local v1, "action":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleIntent, Intent action="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    if-nez v1, :cond_0

    .line 208
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Failure, cannot handle null action!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    return-void

    .line 212
    :cond_0
    const/4 v2, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x5

    const/4 v5, 0x3

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x1

    sparse-switch v3, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v3, "com.sec.internal.ims.euc.test.action.INCOMING_PERSISTENT_EUCR"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :sswitch_1
    const-string v3, "com.sec.internal.ims.euc.test.action.SEND_EUCR_RESPONSE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x6

    goto :goto_0

    :sswitch_2
    const-string v3, "com.sec.internal.ims.euc.test.action.INCOMING_NOTIFICATION_EUCR"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v5

    goto :goto_0

    :sswitch_3
    const-string v3, "com.sec.internal.ims.euc.test.action.INCOMING_VOLATILE_EUCR"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v8

    goto :goto_0

    :sswitch_4
    const-string v3, "com.sec.internal.ims.euc.test.action.INCOMING_USER_CONSENT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v4

    goto :goto_0

    :sswitch_5
    const-string v3, "com.sec.internal.ims.euc.test.action.INCOMING_ACKNOWLEDGEMENT_EUCR"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v7

    goto :goto_0

    :sswitch_6
    const-string v3, "com.sec.internal.ims.euc.test.action.INCOMING_SYSTEM_EUCR"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v6

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 252
    sget-object v2, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleIntent, unsupported action: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 249
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/euc/EucModule;->handleEucTestSendResponse(Landroid/content/Intent;)V

    .line 250
    goto :goto_1

    .line 243
    :pswitch_1
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    .line 244
    invoke-interface {v2, p1}, Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;->createUserConsent(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;

    move-result-object v2

    .line 245
    .local v2, "moduleUserConsentMessage":Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;
    const/4 v3, 0x7

    .line 246
    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 245
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 247
    goto :goto_1

    .line 237
    .end local v2    # "moduleUserConsentMessage":Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;
    :pswitch_2
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    invoke-interface {v2, p1}, Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;->createSystemRequest(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;

    move-result-object v2

    .line 239
    .local v2, "moduleSystemMessage":Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;
    invoke-direct {p0, v4, v2}, Lcom/sec/internal/ims/euc/EucModule;->handleEucTestIncomingRequest(ILjava/lang/Object;)V

    .line 241
    goto :goto_1

    .line 231
    .end local v2    # "moduleSystemMessage":Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;
    :pswitch_3
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    .line 232
    invoke-interface {v2, p1}, Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;->createNotification(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucNotification;

    move-result-object v2

    .line 233
    .local v2, "moduleNotificationMessage":Lcom/sec/internal/ims/euc/data/resip/IEucNotification;
    invoke-direct {p0, v5, v2}, Lcom/sec/internal/ims/euc/EucModule;->handleEucTestIncomingRequest(ILjava/lang/Object;)V

    .line 235
    goto :goto_1

    .line 225
    .end local v2    # "moduleNotificationMessage":Lcom/sec/internal/ims/euc/data/resip/IEucNotification;
    :pswitch_4
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    .line 226
    invoke-interface {v2, p1}, Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;->createAcknowledgement(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;

    move-result-object v2

    .line 227
    .local v2, "moduleAcknowledgementMessage":Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;
    invoke-direct {p0, v6, v2}, Lcom/sec/internal/ims/euc/EucModule;->handleEucTestIncomingRequest(ILjava/lang/Object;)V

    .line 229
    goto :goto_1

    .line 220
    .end local v2    # "moduleAcknowledgementMessage":Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;
    :pswitch_5
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    invoke-interface {v2, p1}, Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;->createVolatile(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    move-result-object v2

    .line 221
    .local v2, "moduleVolatileMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    invoke-direct {p0, v7, v2}, Lcom/sec/internal/ims/euc/EucModule;->handleEucTestIncomingRequest(ILjava/lang/Object;)V

    .line 223
    goto :goto_1

    .line 214
    .end local v2    # "moduleVolatileMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    :pswitch_6
    iget-object v2, p0, Lcom/sec/internal/ims/euc/EucModule;->mTestEventsFactory:Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;

    invoke-interface {v2, p1}, Lcom/sec/internal/ims/euc/test/IEucTestEventsFactory;->createPersistent(Landroid/content/Intent;)Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    move-result-object v2

    .line 216
    .local v2, "modulePersistentMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    invoke-direct {p0, v8, v2}, Lcom/sec/internal/ims/euc/EucModule;->handleEucTestIncomingRequest(ILjava/lang/Object;)V

    .line 218
    nop

    .line 256
    .end local v1    # "action":Ljava/lang/String;
    .end local v2    # "modulePersistentMessage":Lcom/sec/internal/ims/euc/data/resip/IEucRequest;
    :goto_1
    goto :goto_2

    .line 257
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleIntent, unsupported category: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4c7f4d6d -> :sswitch_6
        -0x28425480 -> :sswitch_5
        0x2b2052a2 -> :sswitch_4
        0x44f7fe46 -> :sswitch_3
        0x478f6257 -> :sswitch_2
        0x50348227 -> :sswitch_1
        0x78bdcd2b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 386
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 389
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 440
    :pswitch_1
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->handleEucPhoneIdChanged()V

    .line 441
    goto/16 :goto_0

    .line 421
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 422
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleSimRefresh(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 423
    goto/16 :goto_0

    .line 417
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 418
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleSimReady(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 419
    goto/16 :goto_0

    .line 414
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/ImsRegistration;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->handleDeregistered(Lcom/sec/ims/ImsRegistration;)V

    .line 415
    goto/16 :goto_0

    .line 411
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/ims/ImsRegistration;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->handleRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 412
    goto/16 :goto_0

    .line 425
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->handleConfigured(I)V

    .line 426
    goto :goto_0

    .line 443
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->handleServiceSwitched(I)V

    .line 444
    goto :goto_0

    .line 437
    :pswitch_8
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->handleStop()V

    .line 438
    goto :goto_0

    .line 434
    :pswitch_9
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->handleStart()V

    .line 435
    goto :goto_0

    .line 431
    :pswitch_a
    invoke-direct {p0}, Lcom/sec/internal/ims/euc/EucModule;->handleInit()V

    .line 432
    goto :goto_0

    .line 428
    :pswitch_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->handleIncomingAutoconfUserConsent(Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;)V

    .line 429
    goto :goto_0

    .line 446
    :pswitch_c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleReconfigurationResponse(Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;I)V

    .line 447
    goto :goto_0

    .line 407
    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 408
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleIncomingSystemMessage(Lcom/sec/internal/ims/euc/data/resip/IEucSystemRequest;)V

    .line 409
    goto :goto_0

    .line 399
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 400
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleIncomingAckMessage(Lcom/sec/internal/ims/euc/data/resip/IEucAcknowledgment;)V

    .line 401
    goto :goto_0

    .line 403
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 404
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/euc/data/resip/IEucNotification;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleIncomingNotificationMessage(Lcom/sec/internal/ims/euc/data/resip/IEucNotification;)V

    .line 405
    goto :goto_0

    .line 395
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_10
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 396
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleIncomingVolatileMessage(Lcom/sec/internal/ims/euc/data/resip/IEucRequest;)V

    .line 397
    goto :goto_0

    .line 391
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :pswitch_11
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 392
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/euc/data/resip/IEucRequest;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/euc/EucModule;->handleIncomingPersistentMessage(Lcom/sec/internal/ims/euc/data/resip/IEucRequest;)V

    .line 393
    nop

    .line 451
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public init()V
    .locals 2

    .line 316
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 319
    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 320
    return-void
.end method

.method public onConfigured(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 340
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigured, phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onConfigured(I)V

    .line 343
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0xf

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 344
    return-void
.end method

.method public onDeregistered(Lcom/sec/ims/ImsRegistration;I)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "errorCode"    # I

    .line 363
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDeregistered, errorCode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDeregistered() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistered(Lcom/sec/ims/ImsRegistration;I)V

    .line 367
    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 368
    return-void
.end method

.method public onDeregistering(Lcom/sec/ims/ImsRegistration;)V
    .locals 2
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 357
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeregistering"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onDeregistering(Lcom/sec/ims/ImsRegistration;)V

    .line 359
    return-void
.end method

.method public onRegistered(Lcom/sec/ims/ImsRegistration;)V
    .locals 3
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 348
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistered() services : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistered() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onRegistered(Lcom/sec/ims/ImsRegistration;)V

    .line 352
    const/16 v0, 0x10

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 353
    return-void
.end method

.method public onServiceSwitched(ILandroid/content/ContentValues;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "switchStatus"    # Landroid/content/ContentValues;

    .line 378
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceSwitched, phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", switchStatus = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onServiceSwitched(ILandroid/content/ContentValues;)V

    .line 381
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0xe

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 382
    return-void
.end method

.method public onSimChanged(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 372
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSimChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->onSimChanged(I)V

    .line 374
    return-void
.end method

.method public start()V
    .locals 2

    .line 324
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->start()V

    .line 327
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 328
    return-void
.end method

.method public stop()V
    .locals 2

    .line 332
    sget-object v0, Lcom/sec/internal/ims/euc/EucModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->stop()V

    .line 335
    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/euc/EucModule;->sendMessage(Landroid/os/Message;)Z

    .line 336
    return-void
.end method
