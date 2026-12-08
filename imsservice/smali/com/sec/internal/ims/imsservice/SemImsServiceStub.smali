.class public Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
.super Lcom/samsung/android/ims/ISemImsService$Stub;
.source "SemImsServiceStub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/SemImsServiceStub$ImsRegistrationCallBack;
    }
.end annotation


# static fields
.field private static final IMS_SEAPI_SERVICE:Ljava/lang/String; = "ImsBase"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PERMISSION:Ljava/lang/String; = "com.sec.imsservice.PERMISSION"

.field private static sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mCoreThread:Landroid/os/HandlerThread;

.field private mRegCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/imsservice/SemImsServiceStub$ImsRegistrationCallBack;",
            ">;"
        }
    .end annotation
.end field

.field private mRegListeners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/os/RemoteCallbackList<",
            "Lcom/samsung/android/ims/ISemImsRegistrationListener;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    .line 44
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 50
    invoke-direct {p0}, Lcom/samsung/android/ims/ISemImsService$Stub;-><init>()V

    .line 47
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegListeners:Ljava/util/Map;

    .line 48
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegCallbacks:Ljava/util/Map;

    .line 51
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mContext:Landroid/content/Context;

    .line 52
    new-instance v0, Landroid/os/HandlerThread;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mCoreThread:Landroid/os/HandlerThread;

    .line 53
    const-string v0, "ImsBase"

    invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 54
    sget-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v1, "SemImsServiceStub added"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/SemImsServiceStub;Lcom/sec/ims/ImsRegistration;)Lcom/samsung/android/ims/SemImsRegistration;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    .param p1, "x1"    # Lcom/sec/ims/ImsRegistration;

    .line 40
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->buildSemImsRegistration(Lcom/sec/ims/ImsRegistration;)Lcom/samsung/android/ims/SemImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/SemImsServiceStub;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    .line 40
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegListeners:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/SemImsServiceStub;Lcom/sec/ims/ImsRegistrationError;)Lcom/samsung/android/ims/SemImsRegistrationError;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    .param p1, "x1"    # Lcom/sec/ims/ImsRegistrationError;

    .line 40
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->buildSemImsRegistrationError(Lcom/sec/ims/ImsRegistrationError;)Lcom/samsung/android/ims/SemImsRegistrationError;

    move-result-object v0

    return-object v0
.end method

.method private buildSemImsRegistration(Lcom/sec/ims/ImsRegistration;)Lcom/samsung/android/ims/SemImsRegistration;
    .locals 5
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 221
    if-eqz p1, :cond_1

    .line 222
    invoke-static {}, Lcom/samsung/android/ims/SemImsRegistration;->getBuilder()Lcom/samsung/android/ims/SemImsRegistration$Builder;

    move-result-object v0

    .line 223
    .local v0, "registrationBuilder":Lcom/samsung/android/ims/SemImsRegistration$Builder;
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/android/ims/SemImsRegistration$Builder;->setRegiRat(I)Lcom/samsung/android/ims/SemImsRegistration$Builder;

    .line 224
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getNetworkType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/android/ims/SemImsRegistration$Builder;->setPdnType(I)Lcom/samsung/android/ims/SemImsRegistration$Builder;

    .line 225
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/samsung/android/ims/SemImsRegistration$Builder;->setPhoneId(I)Lcom/samsung/android/ims/SemImsRegistration$Builder;

    .line 226
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/android/ims/SemImsRegistration$Builder;->setServices(Ljava/util/Set;)Lcom/samsung/android/ims/SemImsRegistration$Builder;

    .line 227
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPAssociatedUri2nd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/samsung/android/ims/SemImsRegistration$Builder;->setPAssociatedUri2nd(Ljava/lang/String;)Lcom/samsung/android/ims/SemImsRegistration$Builder;

    .line 228
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getRegisteredImpu()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/imsservice/-$$Lambda$SemImsServiceStub$o_iKXiPXfsE1gdGDaJXoFMIWl6o;

    invoke-direct {v2, v0}, Lcom/sec/internal/ims/imsservice/-$$Lambda$SemImsServiceStub$o_iKXiPXfsE1gdGDaJXoFMIWl6o;-><init>(Lcom/samsung/android/ims/SemImsRegistration$Builder;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 229
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getOwnNumber()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 231
    .local v1, "ownNumber":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 232
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-eqz v2, :cond_0

    .line 233
    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/ISimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 235
    .local v3, "imsi":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 237
    const-string v1, ""

    .line 241
    .end local v3    # "imsi":Ljava/lang/String;
    :cond_0
    invoke-virtual {v0, v1}, Lcom/samsung/android/ims/SemImsRegistration$Builder;->setOwnNumber(Ljava/lang/String;)Lcom/samsung/android/ims/SemImsRegistration$Builder;

    .line 242
    new-instance v3, Lcom/samsung/android/ims/SemImsRegistration;

    invoke-direct {v3, v0}, Lcom/samsung/android/ims/SemImsRegistration;-><init>(Lcom/samsung/android/ims/SemImsRegistration$Builder;)V

    .line 243
    .local v3, "registration":Lcom/samsung/android/ims/SemImsRegistration;
    return-object v3

    .line 245
    .end local v0    # "registrationBuilder":Lcom/samsung/android/ims/SemImsRegistration$Builder;
    .end local v1    # "ownNumber":Ljava/lang/String;
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    .end local v3    # "registration":Lcom/samsung/android/ims/SemImsRegistration;
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private buildSemImsRegistrationError(Lcom/sec/ims/ImsRegistrationError;)Lcom/samsung/android/ims/SemImsRegistrationError;
    .locals 5
    .param p1, "registrationError"    # Lcom/sec/ims/ImsRegistrationError;

    .line 249
    new-instance v0, Lcom/samsung/android/ims/SemImsRegistrationError;

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistrationError;->getSipErrorCode()I

    move-result v1

    .line 250
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistrationError;->getSipErrorReason()Ljava/lang/String;

    move-result-object v2

    .line 251
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistrationError;->getDetailedDeregiReason()I

    move-result v3

    .line 252
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistrationError;->getDeregistrationReason()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/samsung/android/ims/SemImsRegistrationError;-><init>(ILjava/lang/String;II)V

    .line 249
    return-object v0
.end method

.method public static getInstance()Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    .locals 2

    .line 58
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->getInstanceInternal()Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    move-result-object v0

    if-nez v0, :cond_1

    .line 60
    :try_start_0
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$UserHandle;->myUserId()I

    move-result v0

    .line 61
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 62
    sget-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Do not initialize on background user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    const/4 v0, 0x0

    return-object v0

    .line 67
    :cond_0
    goto :goto_1

    .line 65
    :catch_0
    move-exception v0

    .line 66
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 69
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v1, "instance is null..."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    const-wide/16 v0, 0x3e8

    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 74
    :goto_2
    goto :goto_0

    .line 72
    :catch_1
    move-exception v0

    .line 73
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/InterruptedException;
    goto :goto_2

    .line 76
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->getInstanceInternal()Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized getInstanceInternal()Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    .locals 2

    const-class v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    monitor-enter v0

    .line 80
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private init()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v2, "com.sec.imsservice.PERMISSION"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mCoreThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 105
    return-void
.end method

.method static synthetic lambda$buildSemImsRegistration$0(Lcom/samsung/android/ims/SemImsRegistration$Builder;Lcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p0, "registrationBuilder"    # Lcom/samsung/android/ims/SemImsRegistration$Builder;
    .param p1, "impu"    # Lcom/sec/ims/util/ImsUri;

    .line 228
    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/samsung/android/ims/SemImsRegistration$Builder;->setRegisteredPublicUserId(Ljava/lang/String;)Lcom/samsung/android/ims/SemImsRegistration$Builder;

    return-void
.end method

.method public static declared-synchronized makeSemImsService(Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    monitor-enter v0

    .line 84
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    if-eqz v1, :cond_0

    .line 85
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Already created."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 89
    :cond_0
    :try_start_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Creating SemImsService"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    new-instance v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    .line 92
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;

    invoke-direct {v1}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->init()V

    .line 94
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Done."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    sget-object v1, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->sInstance:Lcom/sec/internal/ims/imsservice/SemImsServiceStub;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 83
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public getBooleanConfig(Ljava/lang/String;I)Z
    .locals 6
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 180
    sget-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBooleanConfig : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 182
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 183
    .local v0, "dmFields":[Ljava/lang/String;
    const-string v1, "mmtel"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "81"

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 185
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v4, :cond_0

    .line 186
    aput-object v2, v0, v3

    goto :goto_0

    .line 188
    :cond_0
    const-string v1, "93"

    aput-object v1, v0, v3

    goto :goto_0

    .line 190
    :cond_1
    const-string v1, "mmtel-video"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 191
    const-string v1, "94"

    aput-object v1, v0, v3

    .line 197
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigValues([Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v1

    .line 198
    .local v1, "dmValue":Landroid/content/ContentValues;
    if-eqz v1, :cond_4

    .line 199
    aget-object v4, v0, v3

    invoke-virtual {v1, v4}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 200
    .local v4, "result":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 201
    aget-object v3, v0, v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 204
    const-string v2, "3"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    return v2

    .line 206
    :cond_2
    const-string v2, "1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    return v2

    .line 209
    .end local v4    # "result":Ljava/lang/String;
    :cond_3
    goto :goto_1

    .line 210
    :cond_4
    sget-object v2, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    const-string v4, "can not read DM values"

    invoke-static {v2, p2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 212
    :goto_1
    return v3

    .line 194
    .end local v1    # "dmValue":Landroid/content/ContentValues;
    :cond_5
    return v3
.end method

.method public getConfigValues([Ljava/lang/String;I)Landroid/content/ContentValues;
    .locals 1
    .param p1, "fields"    # [Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 124
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigValues([Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getRcsProfileType(I)Ljava/lang/String;
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRcsProfileType(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRegistrationInfoByServiceType(Ljava/lang/String;I)Lcom/samsung/android/ims/SemImsRegistration;
    .locals 3
    .param p1, "serviceType"    # Ljava/lang/String;
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 129
    sget-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRegistrationInfoByServiceType: phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " serviceType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 130
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationInfoByServiceType(Ljava/lang/String;I)Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 131
    .local v0, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->buildSemImsRegistration(Lcom/sec/ims/ImsRegistration;)Lcom/samsung/android/ims/SemImsRegistration;

    move-result-object v1

    return-object v1
.end method

.method public isServiceAvailable(Ljava/lang/String;II)Z
    .locals 1
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "rat"    # I
    .param p3, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 114
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isServiceAvailable(Ljava/lang/String;II)Z

    move-result v0

    return v0
.end method

.method public isSimMobilityActivated(I)Z
    .locals 1
    .param p1, "phoneId"    # I

    .line 109
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isSimMobilityActivated(I)Z

    move-result v0

    return v0
.end method

.method public isVoLteAvailable(I)Z
    .locals 1
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 175
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->hasVoLteSimByPhoneId(I)Z

    move-result v0

    return v0
.end method

.method public registerImsRegistrationListenerForSlot(Lcom/samsung/android/ims/ISemImsRegistrationListener;I)V
    .locals 5
    .param p1, "listener"    # Lcom/samsung/android/ims/ISemImsRegistrationListener;
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 136
    sget-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SemRegisterImsRegistrationListenerForSlot: phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegCallbacks:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 139
    new-instance v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub$ImsRegistrationCallBack;

    invoke-direct {v0, p0, p2}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub$ImsRegistrationCallBack;-><init>(Lcom/sec/internal/ims/imsservice/SemImsServiceStub;I)V

    .line 140
    .local v0, "regCallback":Lcom/sec/internal/ims/imsservice/SemImsServiceStub$ImsRegistrationCallBack;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegCallbacks:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2, v0, v1, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->registerImsRegistrationListener(Lcom/sec/ims/IImsRegistrationListener;ZI)V

    .line 144
    .end local v0    # "regCallback":Lcom/sec/internal/ims/imsservice/SemImsServiceStub$ImsRegistrationCallBack;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegListeners:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 145
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegListeners:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Landroid/os/RemoteCallbackList;

    invoke-direct {v3}, Landroid/os/RemoteCallbackList;-><init>()V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegListeners:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 150
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 151
    .local v0, "registrations":[Lcom/sec/ims/ImsRegistration;
    if-eqz v0, :cond_3

    .line 152
    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_3

    aget-object v3, v0, v1

    .line 153
    .local v3, "registration":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v4

    if-nez v4, :cond_2

    .line 155
    :try_start_0
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->buildSemImsRegistration(Lcom/sec/ims/ImsRegistration;)Lcom/samsung/android/ims/SemImsRegistration;

    move-result-object v4

    invoke-interface {p1, v4}, Lcom/samsung/android/ims/ISemImsRegistrationListener;->onRegistered(Lcom/samsung/android/ims/SemImsRegistration;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    goto :goto_1

    .line 156
    :catch_0
    move-exception v4

    .line 157
    .local v4, "e":Landroid/os/RemoteException;
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 152
    .end local v3    # "registration":Lcom/sec/ims/ImsRegistration;
    .end local v4    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 162
    :cond_3
    return-void
.end method

.method public setRttMode(II)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "mode"    # I

    .line 217
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->setRttMode(II)V

    .line 218
    return-void
.end method

.method public unregisterImsRegistrationListenerForSlot(Lcom/samsung/android/ims/ISemImsRegistrationListener;I)V
    .locals 3
    .param p1, "listener"    # Lcom/samsung/android/ims/ISemImsRegistrationListener;
    .param p2, "phoneId"    # I

    .line 166
    sget-object v0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "semUnregisterImsRegistrationListenerForSlot: phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegListeners:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/SemImsServiceStub;->mRegListeners:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 171
    :cond_0
    return-void
.end method
