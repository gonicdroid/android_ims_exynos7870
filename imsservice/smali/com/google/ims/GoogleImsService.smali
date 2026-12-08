.class public Lcom/google/ims/GoogleImsService;
.super Lcom/android/ims/internal/IImsService$Stub;
.source "GoogleImsService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ims/GoogleImsService$ImsNotifier;,
        Lcom/google/ims/GoogleImsService$ImsRegistrationImpl;
    }
.end annotation


# static fields
.field private static final IMS_CALL_PERMISSION:Ljava/lang/String; = "android.permission.ACCESS_IMS_CALL_SERVICE"

.field private static final IMS_SERVICE:Ljava/lang/String; = "ims6"

.field private static final LOG_TAG:Ljava/lang/String; = "GoogleImsService"

.field private static mInstance:Lcom/google/ims/GoogleImsService;

.field private static mMultEndPoints:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/google/ims/ImsMultiEndPointImpl;",
            ">;"
        }
    .end annotation
.end field

.field private static mServiceIdRef:I

.field private static mServiceList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/google/ims/internal/ServiceProfile;",
            ">;"
        }
    .end annotation
.end field

.field private static mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

.field private static mSmsListenerList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/ims/aidl/IImsSmsListener;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mCallSessionList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/google/ims/ImsCallSessionImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

.field private mConferenceHost:Lcom/google/ims/ImsCallSessionImpl;

.field private mConfigs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/ims/internal/IImsConfig;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mImsConferenceState:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field private mImsEcbmList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/google/ims/ImsEcbmImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mImsNotifier:Lcom/google/ims/GoogleImsService$ImsNotifier;

.field private mIsInitialMerge:Z

.field private mOwnUris:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneCount:I

.field private mRegistrations:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/telephony/ims/aidl/IImsRegistration;",
            ">;"
        }
    .end annotation
.end field

.field private mSecMmtelListener:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/ims/internal/ISecImsMmTelEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mServiceUrn:Ljava/lang/String;

.field private mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

.field private mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

.field private mUtList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/ims/internal/IImsUt;",
            ">;"
        }
    .end annotation
.end field

.field private mUtServiceModule:Lcom/sec/internal/ims/ss/UtServiceModule;

.field private mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 96
    const/4 v0, 0x0

    sput v0, Lcom/google/ims/GoogleImsService;->mServiceIdRef:I

    .line 97
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    .line 101
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Lcom/google/ims/GoogleImsService;->mMultEndPoints:Ljava/util/Map;

    .line 107
    const/4 v1, 0x0

    sput-object v1, Lcom/google/ims/GoogleImsService;->mInstance:Lcom/google/ims/GoogleImsService;

    .line 115
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v2, Lcom/google/ims/GoogleImsService;->mSmsListenerList:Ljava/util/Map;

    .line 116
    const/4 v2, 0x2

    new-array v2, v2, [Lcom/google/ims/ImsSmsImpl;

    aput-object v1, v2, v0

    const/4 v0, 0x1

    aput-object v1, v2, v0

    sput-object v2, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    .line 118
    invoke-direct {p0}, Lcom/android/ims/internal/IImsService$Stub;-><init>()V

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    .line 98
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/google/ims/GoogleImsService;->mUtList:Ljava/util/Map;

    .line 99
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsEcbmList:Ljava/util/Map;

    .line 100
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/google/ims/GoogleImsService;->mConfigs:Ljava/util/Map;

    .line 102
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/google/ims/GoogleImsService;->mRegistrations:Ljava/util/Map;

    .line 103
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/google/ims/GoogleImsService;->mSecMmtelListener:Ljava/util/Map;

    .line 104
    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 105
    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mUtServiceModule:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 106
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/google/ims/GoogleImsService;->mCallSessionList:Ljava/util/Map;

    .line 108
    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    .line 109
    const/4 v1, 0x0

    iput v1, p0, Lcom/google/ims/GoogleImsService;->mPhoneCount:I

    .line 110
    const-string v2, ""

    iput-object v2, p0, Lcom/google/ims/GoogleImsService;->mServiceUrn:Ljava/lang/String;

    .line 111
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/google/ims/GoogleImsService;->mOwnUris:Ljava/util/Map;

    .line 112
    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 113
    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    .line 949
    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mConferenceHost:Lcom/google/ims/ImsCallSessionImpl;

    .line 950
    iput-boolean v1, p0, Lcom/google/ims/GoogleImsService;->mIsInitialMerge:Z

    .line 951
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    .line 1340
    new-instance v0, Lcom/google/ims/GoogleImsService$ImsNotifier;

    invoke-direct {v0, p0}, Lcom/google/ims/GoogleImsService$ImsNotifier;-><init>(Lcom/google/ims/GoogleImsService;)V

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsNotifier:Lcom/google/ims/GoogleImsService$ImsNotifier;

    .line 119
    iput-object p1, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    .line 120
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 121
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 122
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v2, Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 123
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/UtServiceModule;

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mUtServiceModule:Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 124
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v2, Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 125
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/sms/SmsServiceModule;

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mSmsServiceModule:Lcom/sec/internal/ims/sms/SmsServiceModule;

    .line 126
    const-string v0, "ims6"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    const-string v3, "GoogleImsService"

    if-nez v2, :cond_0

    .line 127
    const-string v2, "Add GoogleImsService"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    invoke-static {v0, p0}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    goto :goto_0

    .line 130
    :cond_0
    const-string v0, "GoogleImsService Already Registered."

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    :goto_0
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getPhoneCount()I

    move-result v0

    iput v0, p0, Lcom/google/ims/GoogleImsService;->mPhoneCount:I

    .line 134
    iget v0, p0, Lcom/google/ims/GoogleImsService;->mPhoneCount:I

    new-array v0, v0, [Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    .line 135
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v2, p0, Lcom/google/ims/GoogleImsService;->mPhoneCount:I

    if-ge v0, v2, :cond_1

    .line 136
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    new-instance v3, Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    invoke-direct {v3}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;-><init>()V

    aput-object v3, v2, v0

    .line 137
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mOwnUris:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v1, [Landroid/net/Uri;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 139
    .end local v0    # "i":I
    :cond_1
    return-void
.end method

.method static synthetic access$000(Lcom/google/ims/GoogleImsService;)Lcom/google/ims/GoogleImsService$ImsNotifier;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;

    .line 90
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsNotifier:Lcom/google/ims/GoogleImsService$ImsNotifier;

    return-object v0
.end method

.method static synthetic access$100(Lcom/google/ims/GoogleImsService;ILcom/sec/ims/ImsRegistration;)Z
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;
    .param p1, "x1"    # I
    .param p2, "x2"    # Lcom/sec/ims/ImsRegistration;

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/google/ims/GoogleImsService;->isOwnUrisChanged(ILcom/sec/ims/ImsRegistration;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$200(Lcom/google/ims/GoogleImsService;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;

    .line 90
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mOwnUris:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300()Ljava/util/Map;
    .locals 1

    .line 90
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$400(Lcom/google/ims/GoogleImsService;)Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;

    .line 90
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    return-object v0
.end method

.method static synthetic access$500(Lcom/google/ims/GoogleImsService;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;

    .line 90
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mSecMmtelListener:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$600()Ljava/util/Map;
    .locals 1

    .line 90
    sget-object v0, Lcom/google/ims/GoogleImsService;->mMultEndPoints:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$700(Lcom/google/ims/GoogleImsService;I)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;
    .param p1, "x1"    # I

    .line 90
    invoke-direct {p0, p1}, Lcom/google/ims/GoogleImsService;->getMdecTypeFromRegHandle(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$800(Lcom/google/ims/GoogleImsService;)[Landroid/telephony/ims/feature/ImsFeature$Capabilities;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;

    .line 90
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    return-object v0
.end method

.method static synthetic access$900(Lcom/google/ims/GoogleImsService;Landroid/telephony/ims/feature/ImsFeature$Capabilities;)[I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/GoogleImsService;
    .param p1, "x1"    # Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    .line 90
    invoke-direct {p0, p1}, Lcom/google/ims/GoogleImsService;->convertCapaToFeature(Landroid/telephony/ims/feature/ImsFeature$Capabilities;)[I

    move-result-object v0

    return-object v0
.end method

.method private convertCapaToFeature(Landroid/telephony/ims/feature/ImsFeature$Capabilities;)[I
    .locals 4
    .param p1, "capabilities"    # Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    .line 1208
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 1218
    .local v0, "features":[I
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->isCapable(I)Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_0

    .line 1219
    const/4 v2, 0x0

    aput v2, v0, v2

    .line 1220
    aput v3, v0, v3

    .line 1223
    :cond_0
    invoke-virtual {p1, v3}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->isCapable(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1224
    aput v1, v0, v1

    .line 1225
    const/4 v1, 0x3

    aput v1, v0, v1

    .line 1228
    :cond_1
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->isCapable(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1229
    aput v1, v0, v1

    .line 1230
    const/4 v1, 0x5

    aput v1, v0, v1

    .line 1232
    :cond_2
    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->isCapable(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1233
    const-string v1, "GoogleImsService"

    const-string v2, "FEATURE_TYPE_SMS_OVER_LTE"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1234
    const/4 v1, 0x6

    aput v1, v0, v1

    .line 1235
    const/4 v1, 0x7

    aput v1, v0, v1

    .line 1237
    :cond_3
    return-object v0

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method private extractOwnUrisFromReg(Lcom/sec/ims/ImsRegistration;)[Landroid/net/Uri;
    .locals 2
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 1268
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1272
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$kEr4HAv69pFDdTVCtUt3rynjCAE;

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$5mOYeAQ0qEmtjqY_Oh4y6RxCiXg;

    .line 1273
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$QPDHJRKSab5WiKFnlRa8ks-Azjc;

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/net/Uri;

    .line 1272
    return-object v0

    .line 1269
    :cond_1
    :goto_0
    const/4 v0, 0x0

    new-array v0, v0, [Landroid/net/Uri;

    return-object v0
.end method

.method private getCmcRegHandle(Lcom/google/ims/internal/ServiceProfile;I)I
    .locals 6
    .param p1, "service"    # Lcom/google/ims/internal/ServiceProfile;
    .param p2, "mdecType"    # I

    .line 1241
    invoke-virtual {p1}, Lcom/google/ims/internal/ServiceProfile;->getServiceClass()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1243
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1244
    .local v0, "registrationList":[Lcom/sec/ims/ImsRegistration;
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1245
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v4

    invoke-virtual {p1}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v5

    if-ne v4, v5, :cond_0

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1246
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v4

    if-ne v4, p2, :cond_0

    .line 1247
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v1

    return v1

    .line 1244
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1251
    .end local v0    # "registrationList":[Lcom/sec/ims/ImsRegistration;
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method private getEcbmInterfaceForPhoneId(I)Lcom/google/ims/ImsEcbmImpl;
    .locals 3
    .param p1, "phoneId"    # I

    .line 697
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getEcbmInterfaceForPhoneId"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsEcbmList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 699
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsEcbmList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/ImsEcbmImpl;

    return-object v0

    .line 701
    :cond_0
    new-instance v0, Lcom/google/ims/ImsEcbmImpl;

    invoke-direct {v0}, Lcom/google/ims/ImsEcbmImpl;-><init>()V

    .line 702
    .local v0, "ecbm":Lcom/google/ims/ImsEcbmImpl;
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsEcbmList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 703
    return-object v0
.end method

.method private getIncreasedServiceId()I
    .locals 2

    .line 149
    sget v0, Lcom/google/ims/GoogleImsService;->mServiceIdRef:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/google/ims/GoogleImsService;->mServiceIdRef:I

    .line 150
    sget v0, Lcom/google/ims/GoogleImsService;->mServiceIdRef:I

    const/16 v1, 0xfe

    if-lt v0, v1, :cond_0

    .line 151
    const/4 v0, 0x0

    sput v0, Lcom/google/ims/GoogleImsService;->mServiceIdRef:I

    .line 153
    :cond_0
    sget v0, Lcom/google/ims/GoogleImsService;->mServiceIdRef:I

    return v0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/google/ims/GoogleImsService;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/google/ims/GoogleImsService;

    monitor-enter v0

    .line 142
    :try_start_0
    sget-object v1, Lcom/google/ims/GoogleImsService;->mInstance:Lcom/google/ims/GoogleImsService;

    if-nez v1, :cond_0

    .line 143
    new-instance v1, Lcom/google/ims/GoogleImsService;

    invoke-direct {v1, p0}, Lcom/google/ims/GoogleImsService;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/google/ims/GoogleImsService;->mInstance:Lcom/google/ims/GoogleImsService;

    .line 145
    :cond_0
    sget-object v1, Lcom/google/ims/GoogleImsService;->mInstance:Lcom/google/ims/GoogleImsService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 141
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getMdecTypeFromRegHandle(I)I
    .locals 5
    .param p1, "regHandle"    # I

    .line 1256
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 1257
    .local v0, "registrationList":[Lcom/sec/ims/ImsRegistration;
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1258
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v4

    if-ne p1, v4, :cond_0

    .line 1259
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1260
    invoke-virtual {v3}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v1

    return v1

    .line 1257
    .end local v3    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1264
    :cond_1
    const/4 v1, -0x1

    return v1
.end method

.method public static getRegistrationTech(I)I
    .locals 2
    .param p0, "networkType"    # I

    .line 1162
    const/16 v0, 0xd

    if-ne p0, v0, :cond_0

    .line 1163
    const/4 v0, 0x0

    return v0

    .line 1164
    :cond_0
    invoke-static {p0}, Landroid/telephony/TelephonyManager;->getNetworkClass(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1165
    return v1

    .line 1166
    :cond_1
    const/16 v0, 0x12

    if-ne p0, v0, :cond_2

    .line 1167
    const/4 v0, 0x1

    return v0

    .line 1170
    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method private isOwnUrisChanged(ILcom/sec/ims/ImsRegistration;)Z
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 1277
    invoke-direct {p0, p2}, Lcom/google/ims/GoogleImsService;->extractOwnUrisFromReg(Lcom/sec/ims/ImsRegistration;)[Landroid/net/Uri;

    move-result-object v0

    .line 1279
    .local v0, "latestUris":[Landroid/net/Uri;
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mOwnUris:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    invoke-static {v1, v0}, Ljava/util/Arrays;->deepEquals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1280
    const/4 v1, 0x0

    return v1

    .line 1283
    :cond_0
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mOwnUris:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1284
    const/4 v1, 0x1

    return v1
.end method

.method static synthetic lambda$extractOwnUrisFromReg$2(Lcom/sec/ims/util/NameAddr;)Z
    .locals 1
    .param p0, "impu"    # Lcom/sec/ims/util/NameAddr;

    .line 1272
    invoke-virtual {p0}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/UriUtil;->hasMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$extractOwnUrisFromReg$3(Lcom/sec/ims/util/NameAddr;)Landroid/net/Uri;
    .locals 2
    .param p0, "impu"    # Lcom/sec/ims/util/NameAddr;

    .line 1273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$extractOwnUrisFromReg$4(I)[Landroid/net/Uri;
    .locals 1
    .param p0, "x$0"    # I

    .line 1273
    new-array v0, p0, [Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic lambda$open$0(IILjava/util/Map$Entry;)Z
    .locals 1
    .param p0, "serviceClass"    # I
    .param p1, "phoneId"    # I
    .param p2, "value"    # Ljava/util/Map$Entry;

    .line 197
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 198
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getServiceClass()I

    move-result v0

    if-ne v0, p0, :cond_0

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v0

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 197
    :goto_0
    return v0
.end method

.method static synthetic lambda$open$1(Ljava/util/Map$Entry;)Ljava/lang/Integer;
    .locals 1
    .param p0, "value"    # Ljava/util/Map$Entry;

    .line 199
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method


# virtual methods
.method public acknowledgeSms(IIII)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageRef"    # I
    .param p4, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 846
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "acknowledgeSms"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "acknowledgeSms["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]: token "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " messageRef "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " result "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    .line 851
    aget-object v0, v0, p1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/google/ims/ImsSmsImpl;->acknowledgeSms(IIII)V

    .line 852
    return-void

    .line 849
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public acknowledgeSmsReport(IIII)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageRef"    # I
    .param p4, "result"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 856
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "acknowledgeSmsReport"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 857
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "acknowledgeSmsReport["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]: token "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " messageRef "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " result "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    .line 861
    aget-object v0, v0, p1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/google/ims/ImsSmsImpl;->acknowledgeSmsReport(IIII)V

    .line 862
    return-void

    .line 859
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public acknowledgeSmsWithPdu(III[B)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "msgRef"    # I
    .param p4, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 866
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "acknowledgeSmsWithPdu"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 867
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "acknowledgeSmsWithPdu["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    .line 871
    aget-object v0, v0, p1

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/google/ims/ImsSmsImpl;->acknowledgeSmsWithPdu(III[B)V

    .line 872
    return-void

    .line 869
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public addRegistrationListener(IILcom/android/ims/internal/IImsRegistrationListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "serviceClass"    # I
    .param p3, "listener"    # Lcom/android/ims/internal/IImsRegistrationListener;

    .line 315
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "addRegistrationListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    return-void
.end method

.method public changeAudioPath(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "direction"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 759
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "changeAudioPath"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 760
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v0, :cond_0

    .line 763
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->updateAudioInterface(II)V

    .line 764
    return-void

    .line 761
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public close(I)V
    .locals 3
    .param p1, "serviceId"    # I

    .line 240
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "close"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    .line 245
    :cond_0
    return-void
.end method

.method public createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;
    .locals 11
    .param p1, "serviceId"    # I
    .param p2, "serviceType"    # I
    .param p3, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 340
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "createCallProfile"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createCallProfile with service : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", callType : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    .line 345
    .local v0, "service":Lcom/google/ims/internal/ServiceProfile;
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/ims/GoogleImsService;->isConnected(III)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 346
    new-instance v1, Landroid/telephony/ims/ImsCallProfile;

    invoke-direct {v1, p2, p3}, Landroid/telephony/ims/ImsCallProfile;-><init>(II)V

    .line 347
    .local v1, "profile":Landroid/telephony/ims/ImsCallProfile;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    .line 348
    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    .line 349
    .local v2, "registrations":[Lcom/sec/ims/ImsRegistration;
    if-eqz v2, :cond_4

    .line 350
    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_4

    aget-object v6, v2, v5

    .line 352
    .local v6, "regi":Lcom/sec/ims/ImsRegistration;
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v7, 0x2

    if-eq p2, v7, :cond_0

    .line 353
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 354
    goto :goto_3

    .line 357
    :cond_0
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    .line 358
    .local v8, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v8, v9, :cond_2

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_1

    goto :goto_1

    :cond_1
    move v9, v4

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v9, 0x1

    .line 360
    .local v9, "supportHeldHostMerge":Z
    :goto_2
    const-string v10, "SupportHeldHostMerge"

    invoke-virtual {v1, v10, v9}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 363
    if-eq p2, v7, :cond_3

    .line 364
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v7

    if-nez v7, :cond_3

    .line 365
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "CallRadioTech"

    invoke-virtual {v1, v4, v3}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 366
    goto :goto_4

    .line 350
    .end local v6    # "regi":Lcom/sec/ims/ImsRegistration;
    .end local v8    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v9    # "supportHeldHostMerge":Z
    :cond_3
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 371
    :cond_4
    :goto_4
    return-object v1

    .line 373
    .end local v1    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local v2    # "registrations":[Lcom/sec/ims/ImsRegistration;
    :cond_5
    new-instance v1, Landroid/os/RemoteException;

    invoke-direct {v1}, Landroid/os/RemoteException;-><init>()V

    throw v1
.end method

.method public createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;
    .locals 19
    .param p1, "serviceId"    # I
    .param p2, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .param p3, "listener"    # Lcom/android/ims/internal/IImsCallSessionListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/lang/UnsupportedOperationException;
        }
    .end annotation

    .line 386
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "com.samsung.telephony.extra.CMC_DIAL_FROM"

    const-string v4, "com.samsung.telephony.extra.CMC_BOUND_SESSION_ID"

    const-string v5, "com.samsung.telephony.extra.CMC_TYPE"

    iget-object v6, v1, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v7, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v8, "createCallSession"

    invoke-virtual {v6, v7, v8}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    invoke-virtual/range {p0 .. p1}, Lcom/google/ims/GoogleImsService;->isOpened(I)Z

    move-result v6

    const-string v7, "GoogleImsService"

    if-eqz v6, :cond_16

    iget-object v6, v1, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v6, :cond_16

    .line 393
    sget-object v6, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/ims/internal/ServiceProfile;

    .line 395
    .local v6, "service":Lcom/google/ims/internal/ServiceProfile;
    :try_start_0
    iget-object v8, v1, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getTtyMode(I)I

    move-result v8

    sget v9, Lcom/sec/ims/extensions/Extensions$TelecomManager;->TTY_MODE_OFF:I

    if-eq v8, v9, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 396
    .local v8, "isTtyMode":Z
    :goto_0
    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v9

    invoke-static {v9, v3, v8}, Lcom/google/ims/internal/DataTypeConvertor;->convertToSecCallProfile(ILandroid/telephony/ims/ImsCallProfile;Z)Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v9

    .line 398
    .local v9, "callProfile":Lcom/sec/ims/volte2/data/CallProfile;
    const/4 v12, 0x0

    .line 399
    .local v12, "cmcType":I
    const/4 v13, -0x1

    .line 402
    .local v13, "cmcRegHandle":I
    iget-object v14, v3, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    const-string v15, "OemCallExtras"

    invoke-virtual {v14, v15}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v14

    .line 404
    .local v14, "oemExtras":Landroid/os/Bundle;
    if-eqz v14, :cond_2

    .line 405
    const-string v15, "com.samsung.telephony.extra.CALL_START_WITH_JANSKY_MSISDN"

    invoke-virtual {v14, v15}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 407
    .local v15, "janskyMsisdn":Ljava/lang/String;
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_1

    .line 408
    const-string v10, "createCallSession with Jansky MSISDN"

    invoke-static {v7, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    iget-object v10, v1, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v11

    invoke-virtual {v10, v11, v15}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getNormalizedUri(ILjava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    .line 411
    .local v10, "normalizedUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v10, :cond_1

    .line 412
    invoke-static {v10}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Lcom/sec/ims/volte2/data/CallProfile;->setLineMsisdn(Ljava/lang/String;)V

    .line 413
    invoke-virtual {v9, v10}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 416
    .end local v10    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    invoke-virtual {v14, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 417
    invoke-virtual {v14, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    move v12, v5

    .line 421
    .end local v15    # "janskyMsisdn":Ljava/lang/String;
    :cond_2
    iget-object v5, v1, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v10

    invoke-virtual {v5, v10}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isMdecRegExist(I)Z

    move-result v5
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, ""

    const/4 v11, -0x1

    if-eqz v5, :cond_a

    .line 422
    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "cmcType: "

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    if-eqz v14, :cond_4

    .line 424
    invoke-virtual {v14, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 425
    const/4 v5, -0x1

    .line 426
    .local v5, "boundSessionId":I
    invoke-virtual {v14, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 427
    .end local v5    # "boundSessionId":I
    .local v4, "boundSessionId":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "boundSessionId: "

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    if-lez v4, :cond_3

    .line 429
    invoke-virtual {v9, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setMdecBoundSessionId(I)V

    .line 432
    .end local v4    # "boundSessionId":I
    :cond_3
    invoke-virtual {v14, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 433
    move-object v4, v10

    .line 434
    .local v4, "dialFrom":Ljava/lang/String;
    invoke-virtual {v14, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 435
    .end local v4    # "dialFrom":Ljava/lang/String;
    .local v0, "dialFrom":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 436
    invoke-virtual {v9, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setLetteringText(Ljava/lang/String;)V

    .line 441
    .end local v0    # "dialFrom":Ljava/lang/String;
    :cond_4
    const/4 v0, 0x1

    if-ne v12, v0, :cond_7

    .line 442
    const-string v0, "create session on CMC PD"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getMdecLineSlotIndex()I

    move-result v0

    .line 444
    .local v0, "mdecLineSlotIndex":I
    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v4

    .line 445
    .local v4, "phoneId":I
    const-string/jumbo v5, "phoneId : %d, mdecLineSlotIndex : %d"

    const/4 v15, 0x2

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v16, 0x0

    aput-object v18, v15, v16

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v17, 0x1

    aput-object v18, v15, v17

    invoke-static {v5, v15}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    invoke-direct {v1, v6, v12}, Lcom/google/ims/GoogleImsService;->getCmcRegHandle(Lcom/google/ims/internal/ServiceProfile;I)I

    move-result v5

    move v13, v5

    if-eq v5, v11, :cond_6

    .line 450
    if-ne v0, v4, :cond_5

    .line 455
    .end local v0    # "mdecLineSlotIndex":I
    .end local v4    # "phoneId":I
    goto :goto_2

    .line 451
    .restart local v0    # "mdecLineSlotIndex":I
    .restart local v4    # "phoneId":I
    :cond_5
    const-string/jumbo v5, "phoneId and mdecLineSlotIndex are not matched"

    .line 452
    .local v5, "errMsg":Ljava/lang/String;
    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    new-instance v7, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v7, v5}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .end local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local p0    # "this":Lcom/google/ims/GoogleImsService;
    .end local p1    # "serviceId":I
    .end local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    throw v7

    .line 447
    .end local v5    # "errMsg":Ljava/lang/String;
    .restart local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local p0    # "this":Lcom/google/ims/GoogleImsService;
    .restart local p1    # "serviceId":I
    .restart local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .restart local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    :cond_6
    const-string v5, "CMC PD is not registered."

    .line 448
    .restart local v5    # "errMsg":Ljava/lang/String;
    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    new-instance v7, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v7, v5}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .end local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local p0    # "this":Lcom/google/ims/GoogleImsService;
    .end local p1    # "serviceId":I
    .end local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    throw v7

    .line 456
    .end local v0    # "mdecLineSlotIndex":I
    .end local v4    # "phoneId":I
    .end local v5    # "errMsg":Ljava/lang/String;
    .restart local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local p0    # "this":Lcom/google/ims/GoogleImsService;
    .restart local p1    # "serviceId":I
    .restart local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .restart local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    :cond_7
    const-string v0, "CallPull"

    invoke-virtual {v3, v0}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 457
    const-string v0, "CMC pulling call. Route to SD handle"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    const/4 v12, 0x2

    goto :goto_1

    .line 459
    :cond_8
    iget-object v0, v1, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isVoiceCapable()Z

    move-result v0

    if-nez v0, :cond_9

    .line 460
    const-string v0, "Voice not supported. Route to SD handle"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    const/4 v12, 0x2

    .line 464
    :cond_9
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "service.getPhoneId() : "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "serviceId : "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    invoke-direct {v1, v6, v12}, Lcom/google/ims/GoogleImsService;->getCmcRegHandle(Lcom/google/ims/internal/ServiceProfile;I)I

    move-result v0

    move v13, v0

    .line 469
    :cond_a
    :goto_2
    invoke-virtual {v9, v12}, Lcom/sec/ims/volte2/data/CallProfile;->setCmcType(I)V

    .line 471
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 472
    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    .line 473
    .local v0, "registrations":[Lcom/sec/ims/ImsRegistration;
    if-eqz v0, :cond_10

    .line 474
    array-length v4, v0

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v4, :cond_f

    aget-object v15, v0, v5

    .line 475
    .local v15, "regi":Lcom/sec/ims/ImsRegistration;
    if-eqz v15, :cond_d

    invoke-virtual {v15}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v18

    if-eqz v18, :cond_d

    invoke-virtual {v15}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v18

    if-eqz v18, :cond_d

    invoke-virtual {v15}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v11

    if-eq v12, v11, :cond_b

    .line 476
    move-object/from16 v18, v0

    goto :goto_5

    .line 479
    :cond_b
    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v18, v0

    .end local v0    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .local v18, "registrations":[Lcom/sec/ims/ImsRegistration;
    const-string/jumbo v0, "urn:service:unspecified"

    if-ne v11, v0, :cond_e

    .line 480
    iget-object v0, v1, Lcom/google/ims/GoogleImsService;->mServiceUrn:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 481
    const-string/jumbo v0, "urn:service:sos"

    invoke-virtual {v9, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setUrn(Ljava/lang/String;)V

    goto :goto_4

    .line 483
    :cond_c
    iget-object v0, v1, Lcom/google/ims/GoogleImsService;->mServiceUrn:Ljava/lang/String;

    invoke-virtual {v9, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setUrn(Ljava/lang/String;)V

    .line 484
    iput-object v10, v1, Lcom/google/ims/GoogleImsService;->mServiceUrn:Ljava/lang/String;

    .line 486
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Set service URN: "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getUrn()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 475
    .end local v18    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .restart local v0    # "registrations":[Lcom/sec/ims/ImsRegistration;
    :cond_d
    move-object/from16 v18, v0

    .line 474
    .end local v0    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .end local v15    # "regi":Lcom/sec/ims/ImsRegistration;
    .restart local v18    # "registrations":[Lcom/sec/ims/ImsRegistration;
    :cond_e
    :goto_5
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, v18

    const/4 v11, -0x1

    goto :goto_3

    .end local v18    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .restart local v0    # "registrations":[Lcom/sec/ims/ImsRegistration;
    :cond_f
    move-object/from16 v18, v0

    .end local v0    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .restart local v18    # "registrations":[Lcom/sec/ims/ImsRegistration;
    goto :goto_6

    .line 473
    .end local v18    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .restart local v0    # "registrations":[Lcom/sec/ims/ImsRegistration;
    :cond_10
    move-object/from16 v18, v0

    .line 491
    .end local v0    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .restart local v18    # "registrations":[Lcom/sec/ims/ImsRegistration;
    :goto_6
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSoftphoneEnabled()Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_11

    .line 492
    invoke-virtual {v9}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/4 v5, 0x7

    if-ne v0, v5, :cond_11

    .line 493
    const-string v0, "createCallSession: ATT Softphone : Change Emergency Call type to Normal Voice"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    const/16 v0, 0xd

    invoke-virtual {v9, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 495
    invoke-virtual {v9, v4}, Lcom/sec/ims/volte2/data/CallProfile;->setUrn(Ljava/lang/String;)V

    .line 497
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cmcRegHandle: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    const/4 v0, -0x1

    if-eq v13, v0, :cond_12

    .line 499
    iget-object v0, v1, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v0, v9, v13}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->createSession(Lcom/sec/ims/volte2/data/CallProfile;I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .local v0, "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    goto :goto_7

    .line 500
    .end local v0    # "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    :cond_12
    const/4 v0, 0x1

    if-eq v12, v0, :cond_15

    .line 503
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    .line 504
    .local v0, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    const/4 v5, 0x0

    invoke-direct {v1, v6, v5}, Lcom/google/ims/GoogleImsService;->getCmcRegHandle(Lcom/google/ims/internal/ServiceProfile;I)I

    move-result v5

    .line 505
    .local v5, "volteRegHandle":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSecondaryDevice()Z

    move-result v10

    if-eqz v10, :cond_13

    const/4 v10, -0x1

    if-ne v5, v10, :cond_13

    iget-object v10, v1, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    .line 506
    invoke-static {v10}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v10

    invoke-interface {v10}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isVoiceCapable()Z

    move-result v10

    if-eqz v10, :cond_13

    if-nez v12, :cond_13

    .line 507
    invoke-virtual {v6}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v10

    invoke-static {v10}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v10

    if-nez v10, :cond_13

    .line 508
    const-string/jumbo v10, "setForceCSFB because VoLTE is not registered."

    invoke-static {v7, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    const/4 v7, 0x1

    invoke-virtual {v9, v7}, Lcom/sec/ims/volte2/data/CallProfile;->setForceCSFB(Z)V

    .line 511
    :cond_13
    iget-object v7, v1, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->createSession(Lcom/sec/ims/volte2/data/CallProfile;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v7

    move-object v0, v7

    .line 514
    .end local v5    # "volteRegHandle":I
    .local v0, "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    :goto_7
    if-eqz v0, :cond_14

    .line 518
    const-string v5, "CallRadioTech"

    invoke-virtual {v3, v5}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x12

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    invoke-interface {v0, v5}, Lcom/sec/ims/volte2/IImsCallSession;->setEpdgState(Z)V

    .line 519
    new-instance v5, Lcom/google/ims/ImsCallSessionImpl;

    invoke-direct {v5, v3, v0, v4, v1}, Lcom/google/ims/ImsCallSessionImpl;-><init>(Landroid/telephony/ims/ImsCallProfile;Lcom/sec/ims/volte2/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;Lcom/google/ims/GoogleImsService;)V

    move-object v4, v5

    .line 521
    .local v4, "session":Lcom/google/ims/ImsCallSessionImpl;
    iget-object v5, v1, Lcom/google/ims/GoogleImsService;->mCallSessionList:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/google/ims/ImsCallSessionImpl;->getCallIdInt()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    return-object v4

    .line 515
    .end local v4    # "session":Lcom/google/ims/ImsCallSessionImpl;
    :cond_14
    new-instance v4, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v4}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .end local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local p0    # "this":Lcom/google/ims/GoogleImsService;
    .end local p1    # "serviceId":I
    .end local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    throw v4

    .line 501
    .end local v0    # "secCallSession":Lcom/sec/ims/volte2/IImsCallSession;
    .restart local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local p0    # "this":Lcom/google/ims/GoogleImsService;
    .restart local p1    # "serviceId":I
    .restart local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .restart local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    :cond_15
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .end local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local p0    # "this":Lcom/google/ims/GoogleImsService;
    .end local p1    # "serviceId":I
    .end local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    throw v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 523
    .end local v8    # "isTtyMode":Z
    .end local v9    # "callProfile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v12    # "cmcType":I
    .end local v13    # "cmcRegHandle":I
    .end local v14    # "oemExtras":Landroid/os/Bundle;
    .end local v18    # "registrations":[Lcom/sec/ims/ImsRegistration;
    .restart local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local p0    # "this":Lcom/google/ims/GoogleImsService;
    .restart local p1    # "serviceId":I
    .restart local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .restart local p3    # "listener":Lcom/android/ims/internal/IImsCallSessionListener;
    :catch_0
    move-exception v0

    .line 524
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 526
    .end local v0    # "e":Landroid/os/RemoteException;
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 389
    .end local v6    # "service":Lcom/google/ims/internal/ServiceProfile;
    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "serviceId "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " did not opened"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public enterEmergencyCallbackMode(I)V
    .locals 2
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enterEmergencyCallbackMode with phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1129
    invoke-direct {p0, p1}, Lcom/google/ims/GoogleImsService;->getEcbmInterfaceForPhoneId(I)Lcom/google/ims/ImsEcbmImpl;

    move-result-object v0

    .line 1130
    .local v0, "ecbm":Lcom/google/ims/ImsEcbmImpl;
    invoke-virtual {v0}, Lcom/google/ims/ImsEcbmImpl;->enterEmergencyCallbackMode()V

    .line 1131
    return-void
.end method

.method public getCallSession(I)Lcom/google/ims/ImsCallSessionImpl;
    .locals 2
    .param p1, "callId"    # I

    .line 978
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mCallSessionList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/ImsCallSessionImpl;

    return-object v0
.end method

.method public getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;
    .locals 1

    .line 962
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mConferenceHost:Lcom/google/ims/ImsCallSessionImpl;

    return-object v0
.end method

.method public getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;
    .locals 3
    .param p1, "phoneId"    # I

    .line 666
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getConfigInterface"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mConfigs:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 669
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mConfigs:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsConfig;

    return-object v0

    .line 671
    :cond_0
    new-instance v0, Lcom/google/ims/ImsConfigImpl;

    invoke-direct {v0, p1}, Lcom/google/ims/ImsConfigImpl;-><init>(I)V

    .line 672
    .local v0, "config":Lcom/android/ims/internal/IImsConfig;
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mConfigs:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 817
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public bridge synthetic getEcbmInterface(I)Lcom/android/ims/internal/IImsEcbm;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 90
    invoke-virtual {p0, p1}, Lcom/google/ims/GoogleImsService;->getEcbmInterface(I)Lcom/google/ims/ImsEcbmImpl;

    move-result-object p1

    return-object p1
.end method

.method public getEcbmInterface(I)Lcom/google/ims/ImsEcbmImpl;
    .locals 3
    .param p1, "serviceId"    # I

    .line 689
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getEcbmInterface"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 690
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getEcbmInterface with serviceId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    .line 692
    .local v0, "service":Lcom/google/ims/internal/ServiceProfile;
    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/google/ims/GoogleImsService;->getEcbmInterfaceForPhoneId(I)Lcom/google/ims/ImsEcbmImpl;

    move-result-object v1

    return-object v1
.end method

.method public getImsConferenceState()Landroid/telephony/ims/ImsConferenceState;
    .locals 6

    .line 1009
    new-instance v0, Landroid/telephony/ims/ImsConferenceState;

    invoke-direct {v0}, Landroid/telephony/ims/ImsConferenceState;-><init>()V

    .line 1011
    .local v0, "imsConfState":Landroid/telephony/ims/ImsConferenceState;
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1012
    .local v2, "conference":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/os/Bundle;>;"
    iget-object v3, v0, Landroid/telephony/ims/ImsConferenceState;->mParticipants:Ljava/util/HashMap;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Bundle;

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1013
    .end local v2    # "conference":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/os/Bundle;>;"
    goto :goto_0

    .line 1015
    :cond_0
    return-object v0
.end method

.method public getImsNotifier()Lcom/google/ims/GoogleImsService$ImsNotifier;
    .locals 1

    .line 1337
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsNotifier:Lcom/google/ims/GoogleImsService$ImsNotifier;

    return-object v0
.end method

.method public getMultiEndpointInterface(I)Lcom/android/ims/internal/IImsMultiEndpoint;
    .locals 5
    .param p1, "serviceId"    # I

    .line 736
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getMultiEndpointInterface"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getMultiEndpointInterface with serviceId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    .line 741
    .local v0, "service":Lcom/google/ims/internal/ServiceProfile;
    if-nez v0, :cond_0

    .line 742
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invalid serviceId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    const/4 v1, 0x0

    return-object v1

    .line 746
    :cond_0
    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v1

    .line 748
    .local v1, "phoneId":I
    sget-object v2, Lcom/google/ims/GoogleImsService;->mMultEndPoints:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 749
    sget-object v2, Lcom/google/ims/GoogleImsService;->mMultEndPoints:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/ims/internal/IImsMultiEndpoint;

    return-object v2

    .line 751
    :cond_1
    new-instance v2, Lcom/google/ims/ImsMultiEndPointImpl;

    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v3

    invoke-direct {v2, v3}, Lcom/google/ims/ImsMultiEndPointImpl;-><init>(I)V

    .line 752
    .local v2, "multiEndpoint":Lcom/google/ims/ImsMultiEndPointImpl;
    sget-object v3, Lcom/google/ims/GoogleImsService;->mMultEndPoints:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 753
    return-object v2
.end method

.method public getOirExtraFromDialingNumber(Ljava/lang/String;)I
    .locals 3
    .param p1, "number"    # Ljava/lang/String;

    .line 1134
    const-string/jumbo v0, "unknown"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    .line 1135
    return v1

    .line 1136
    :cond_0
    const-string v0, "RESTRICTED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1137
    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "anonymous"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 1139
    :cond_1
    const-string v0, "Coin line/payphone"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1140
    const/4 v0, 0x4

    return v0

    .line 1141
    :cond_2
    const-string v0, "Interaction with other service"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1142
    const-string v0, "Unavailable"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 1145
    :cond_3
    const/4 v0, 0x2

    return v0

    .line 1143
    :cond_4
    :goto_0
    return v1

    .line 1138
    :cond_5
    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method public getOirExtraFromDialingNumberForDcm(Ljava/lang/String;)I
    .locals 2
    .param p1, "Pletteting"    # Ljava/lang/String;

    .line 1149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getOirExtraFromDialingNumberForDcm :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Anonymous"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1151
    const/4 v0, 0x1

    return v0

    .line 1152
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Coin line/payphone"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1153
    const/4 v0, 0x4

    return v0

    .line 1154
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 1155
    const/4 v0, 0x3

    return v0

    .line 1157
    :cond_2
    const/4 v0, 0x2

    return v0
.end method

.method public getParticipantId(Ljava/lang/String;)I
    .locals 5
    .param p1, "user"    # Ljava/lang/String;

    .line 1076
    const-string v0, "GoogleImsService"

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 1077
    .local v1, "callId":I
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1078
    const-string v2, "find Participant by CallID"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1079
    return v1

    .line 1083
    .end local v1    # "callId":I
    :cond_0
    goto :goto_0

    .line 1081
    :catch_0
    move-exception v1

    .line 1085
    :goto_0
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1086
    .local v2, "participant":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/os/Bundle;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    const-string/jumbo v4, "user"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1087
    const-string v1, "find Participant by User"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1088
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 1090
    .end local v2    # "participant":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/os/Bundle;>;"
    :cond_1
    goto :goto_1

    .line 1092
    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method public getPendingCallSession(ILjava/lang/String;)Lcom/android/ims/internal/IImsCallSession;
    .locals 19
    .param p1, "serviceId"    # I
    .param p2, "callId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 532
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v3, "getPendingCallSession"

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    sget-object v1, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/ims/internal/ServiceProfile;

    .line 534
    .local v1, "service":Lcom/google/ims/internal/ServiceProfile;
    invoke-virtual {v1}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v2

    .line 536
    .local v2, "phoneId":I
    invoke-virtual/range {p0 .. p1}, Lcom/google/ims/GoogleImsService;->isOpened(I)Z

    move-result v3

    const-string v4, "GoogleImsService"

    if-eqz v3, :cond_e

    iget-object v3, v0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v3, :cond_e

    .line 541
    move-object/from16 v5, p2

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getPendingSession(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v3

    .line 542
    .local v3, "session":Lcom/sec/ims/volte2/IImsCallSession;
    invoke-static {}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->values()[Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v6

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getCallStateOrdinal()I

    move-result v7

    aget-object v6, v6, v7

    .line 543
    .local v6, "sessionState":Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    sget-object v7, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndingCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v7, :cond_d

    sget-object v7, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->EndedCall:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    if-eq v6, v7, :cond_d

    .line 548
    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v7

    .line 549
    .local v7, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    new-instance v8, Landroid/telephony/ims/ImsCallProfile;

    .line 550
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v9

    invoke-static {v9}, Lcom/google/ims/internal/DataTypeConvertor;->convertToGoogleCallType(I)I

    move-result v9

    .line 551
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getComposerData()Landroid/os/Bundle;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/google/ims/GoogleImsService;->prepareComposerDataBundle(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v10

    new-instance v11, Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-direct {v11}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>()V

    const/4 v12, 0x1

    invoke-direct {v8, v12, v9, v10, v11}, Landroid/telephony/ims/ImsCallProfile;-><init>(IILandroid/os/Bundle;Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 553
    .local v8, "profile":Landroid/telephony/ims/ImsCallProfile;
    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v9

    .line 554
    .local v9, "registration":Lcom/sec/ims/ImsRegistration;
    if-eqz v9, :cond_3

    .line 555
    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v11

    .line 556
    .local v11, "currentRat":I
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getRadioTech()I

    move-result v13

    if-eqz v13, :cond_0

    .line 557
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getRadioTech()I

    move-result v11

    .line 559
    :cond_0
    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v13

    const/4 v14, 0x2

    const-string v15, "CallRadioTech"

    if-ne v13, v14, :cond_1

    .line 560
    const-string/jumbo v13, "set EXTRA_CALL_RAT_TYPE as RIL_RADIO_TECHNOLOGY_LTE due to call icon in callend screen."

    invoke-static {v4, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    const/16 v13, 0xe

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v15, v13}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 563
    :cond_1
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v15, v13}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    :goto_0
    const/16 v13, 0x12

    if-ne v11, v13, :cond_2

    move v13, v12

    goto :goto_1

    :cond_2
    const/4 v13, 0x0

    :goto_1
    invoke-interface {v3, v13}, Lcom/sec/ims/volte2/IImsCallSession;->setEpdgStateNoNotify(Z)V

    .line 568
    .end local v11    # "currentRat":I
    :cond_3
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v11

    const-string v13, "oi"

    invoke-virtual {v8, v13, v11}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v11

    invoke-static {v11}, Lcom/google/ims/internal/DataTypeConvertor;->convertToGoogleMediaProfile(Lcom/sec/ims/volte2/data/MediaProfile;)Landroid/telephony/ims/ImsStreamMediaProfile;

    move-result-object v11

    iput-object v11, v8, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    .line 571
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v11

    .line 572
    .local v11, "number":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v13

    .line 574
    .local v13, "Pletteting":Ljava/lang/String;
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 575
    const-string/jumbo v11, "unknown"

    .line 578
    :cond_4
    invoke-virtual {v9}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v14

    .line 579
    .local v14, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v15, 0x0

    .line 580
    .local v15, "oir":I
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v14, v10, :cond_5

    .line 581
    invoke-virtual {v0, v13}, Lcom/google/ims/GoogleImsService;->getOirExtraFromDialingNumberForDcm(Ljava/lang/String;)I

    move-result v10

    .end local v15    # "oir":I
    .local v10, "oir":I
    goto :goto_2

    .line 583
    .end local v10    # "oir":I
    .restart local v15    # "oir":I
    :cond_5
    invoke-virtual {v0, v11}, Lcom/google/ims/GoogleImsService;->getOirExtraFromDialingNumber(Ljava/lang/String;)I

    move-result v10

    .line 586
    .end local v15    # "oir":I
    .restart local v10    # "oir":I
    :goto_2
    const-string v15, "oir"

    invoke-virtual {v8, v15, v10}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 587
    const-string v15, "cnap"

    invoke-virtual {v8, v15, v10}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 589
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v15

    const-string v12, "cna"

    invoke-virtual {v8, v12, v15}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 590
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getPhotoRing()Ljava/lang/String;

    move-result-object v12

    const-string v15, "com.samsung.telephony.extra.PHOTO_RING_AVAILABLE"

    invoke-virtual {v8, v15, v12}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getNumberPlus()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    const/4 v15, 0x1

    xor-int/2addr v12, v15

    const-string v15, "com.samsung.telephony.extra.IS_TWO_PHONE_MODE"

    invoke-virtual {v8, v15, v12}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 592
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getIsFocus()Ljava/lang/String;

    move-result-object v12

    const-string v15, "1"

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    move-object/from16 v17, v1

    .end local v1    # "service":Lcom/google/ims/internal/ServiceProfile;
    .local v17, "service":Lcom/google/ims/internal/ServiceProfile;
    const-string v1, "com.samsung.telephony.extra.MT_CONFERENCE"

    invoke-virtual {v8, v1, v12}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 593
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getNumberPlus()Ljava/lang/String;

    move-result-object v1

    const-string v12, "com.samsung.telephony.extra.DUAL_NUMBER"

    invoke-virtual {v8, v12, v1}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getAlertInfo()Ljava/lang/String;

    move-result-object v1

    const-string v12, "com.samsung.telephony.extra.ALERT_INFO"

    invoke-virtual {v8, v12, v1}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getLineMsisdn()Ljava/lang/String;

    move-result-object v1

    const-string v12, "com.samsung.telephony.extra.LINE_MSISDN"

    invoke-virtual {v8, v12, v1}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 596
    iget-object v1, v8, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sec/ims/volte2/data/MediaProfile;->getRttMode()I

    move-result v12

    invoke-virtual {v1, v12}, Landroid/telephony/ims/ImsStreamMediaProfile;->setRttMode(I)V

    .line 597
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 598
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v1

    const-string v12, "com.samsung.telephony.extra.CALL_FORWARDING_REDIRECT_NUMBER"

    invoke-virtual {v8, v12, v1}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 599
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v1

    const-string v12, "anonymous"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string v12, "com.samsung.telephony.extra.CALL_FORWARDING_PRESENTATION"

    if-eqz v1, :cond_6

    .line 600
    invoke-virtual {v8, v12, v15}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 602
    :cond_6
    const-string v1, "0"

    invoke-virtual {v8, v12, v1}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    :cond_7
    :goto_3
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getVerstat()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 609
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getVerstat()Ljava/lang/String;

    move-result-object v1

    const-string v12, "com.samsung.telephony.extra.ims.VERSTAT"

    invoke-virtual {v8, v12, v1}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    :cond_8
    invoke-virtual {v7}, Lcom/sec/ims/volte2/data/CallProfile;->getHDIcon()I

    move-result v1

    const/4 v12, 0x1

    if-ne v1, v12, :cond_9

    .line 613
    const/4 v1, 0x0

    iput v1, v8, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    goto :goto_4

    .line 615
    :cond_9
    const/4 v1, 0x0

    const/4 v12, 0x3

    iput v12, v8, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    .line 618
    :goto_4
    iget-object v12, v0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v12, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isMdecRegExist(I)Z

    move-result v12

    if-eqz v12, :cond_c

    .line 619
    new-instance v12, Landroid/os/Bundle;

    invoke-direct {v12}, Landroid/os/Bundle;-><init>()V

    .line 620
    .local v12, "extras":Landroid/os/Bundle;
    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v15

    .line 621
    .local v15, "mdecType":I
    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v1

    .line 622
    .local v1, "sessionId":I
    move/from16 v18, v2

    .end local v2    # "phoneId":I
    .local v18, "phoneId":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "put cmc sessionId: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    const-string v2, "com.samsung.telephony.extra.CMC_SESSION_ID"

    invoke-virtual {v12, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 624
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "put cmc type: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    const-string v2, "com.samsung.telephony.extra.CMC_TYPE"

    invoke-virtual {v12, v2, v15}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 626
    const/4 v2, 0x1

    if-ne v15, v2, :cond_b

    .line 627
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getMdecLineSlotIndex()I

    move-result v2

    .line 628
    .local v2, "mdecLineSlotIndex":I
    const/4 v5, -0x1

    if-ne v2, v5, :cond_a

    const/16 v16, 0x0

    goto :goto_5

    :cond_a
    move/from16 v16, v2

    :goto_5
    move/from16 v2, v16

    .line 629
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v1

    .end local v1    # "sessionId":I
    .local v16, "sessionId":I
    const-string v1, "getPendingCallSession: put cmc getMdecLineSlotIndex: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    const-string v1, "com.samsung.telephony.extra.CMC_PHONE_ID"

    invoke-virtual {v12, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_6

    .line 626
    .end local v2    # "mdecLineSlotIndex":I
    .end local v16    # "sessionId":I
    .restart local v1    # "sessionId":I
    :cond_b
    move/from16 v16, v1

    .line 632
    .end local v1    # "sessionId":I
    .restart local v16    # "sessionId":I
    :goto_6
    iget-object v1, v8, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    const-string v2, "OemCallExtras"

    invoke-virtual {v1, v2, v12}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_7

    .line 618
    .end local v12    # "extras":Landroid/os/Bundle;
    .end local v15    # "mdecType":I
    .end local v16    # "sessionId":I
    .end local v18    # "phoneId":I
    .local v2, "phoneId":I
    :cond_c
    move/from16 v18, v2

    .line 635
    .end local v2    # "phoneId":I
    .restart local v18    # "phoneId":I
    :goto_7
    new-instance v1, Lcom/google/ims/ImsCallSessionImpl;

    const/4 v2, 0x0

    invoke-direct {v1, v8, v3, v2, v0}, Lcom/google/ims/ImsCallSessionImpl;-><init>(Landroid/telephony/ims/ImsCallProfile;Lcom/sec/ims/volte2/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;Lcom/google/ims/GoogleImsService;)V

    .line 636
    .local v1, "imsCallSessionImpl":Lcom/google/ims/ImsCallSessionImpl;
    iget-object v2, v0, Lcom/google/ims/GoogleImsService;->mCallSessionList:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallIdInt()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    return-object v1

    .line 543
    .end local v7    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v8    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local v9    # "registration":Lcom/sec/ims/ImsRegistration;
    .end local v10    # "oir":I
    .end local v11    # "number":Ljava/lang/String;
    .end local v13    # "Pletteting":Ljava/lang/String;
    .end local v14    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v17    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local v18    # "phoneId":I
    .local v1, "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local v2    # "phoneId":I
    :cond_d
    move-object/from16 v17, v1

    move/from16 v18, v2

    .line 544
    .end local v1    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local v2    # "phoneId":I
    .restart local v17    # "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local v18    # "phoneId":I
    const-string v1, "Incoming call was already ended."

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    new-instance v1, Landroid/os/RemoteException;

    invoke-direct {v1}, Landroid/os/RemoteException;-><init>()V

    throw v1

    .line 536
    .end local v3    # "session":Lcom/sec/ims/volte2/IImsCallSession;
    .end local v6    # "sessionState":Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .end local v17    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local v18    # "phoneId":I
    .restart local v1    # "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local v2    # "phoneId":I
    :cond_e
    move-object/from16 v17, v1

    move/from16 v18, v2

    .line 537
    .end local v1    # "service":Lcom/google/ims/internal/ServiceProfile;
    .end local v2    # "phoneId":I
    .restart local v17    # "service":Lcom/google/ims/internal/ServiceProfile;
    .restart local v18    # "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "serviceId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " did not opened"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    new-instance v1, Landroid/os/RemoteException;

    invoke-direct {v1}, Landroid/os/RemoteException;-><init>()V

    throw v1
.end method

.method public getRegistration(I)Landroid/telephony/ims/aidl/IImsRegistration;
    .locals 3
    .param p1, "phoneId"    # I

    .line 301
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getRegistration"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mRegistrations:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 304
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mRegistrations:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/aidl/IImsRegistration;

    return-object v0

    .line 306
    :cond_0
    new-instance v0, Lcom/google/ims/GoogleImsService$ImsRegistrationImpl;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/GoogleImsService$ImsRegistrationImpl;-><init>(Lcom/google/ims/GoogleImsService;I)V

    .line 307
    .local v0, "regi":Landroid/telephony/ims/aidl/IImsRegistration;
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mRegistrations:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    return-object v0
.end method

.method public getSmsFormat(I)Ljava/lang/String;
    .locals 3
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 904
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getSmsFormat"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 906
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    .line 909
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSmsFormat ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v1, v1, p1

    invoke-virtual {v1, p1}, Lcom/google/ims/ImsSmsImpl;->getSmsFormat(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v0, v0, p1

    invoke-virtual {v0, p1}, Lcom/google/ims/ImsSmsImpl;->getSmsFormat(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 907
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public getTrn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "srcMsisdn"    # Ljava/lang/String;
    .param p2, "dstMsisdn"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 786
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getTrn"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v0, :cond_0

    .line 791
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getTrn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 788
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public getUtInterface(I)Lcom/android/ims/internal/IImsUt;
    .locals 5
    .param p1, "serviceId"    # I

    .line 650
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getUtInterface"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 652
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    .line 653
    .local v0, "service":Lcom/google/ims/internal/ServiceProfile;
    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v1

    .line 655
    .local v1, "phoneId":I
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mUtList:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 656
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mUtList:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/ims/internal/IImsUt;

    return-object v2

    .line 658
    :cond_0
    new-instance v2, Lcom/google/ims/ImsUtImpl;

    invoke-direct {v2, v1}, Lcom/google/ims/ImsUtImpl;-><init>(I)V

    .line 659
    .local v2, "ut":Lcom/android/ims/internal/IImsUt;
    iget-object v3, p0, Lcom/google/ims/GoogleImsService;->mUtList:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 660
    return-object v2
.end method

.method public getVideoCallProvider(I)Lcom/android/ims/internal/IImsVideoCallProvider;
    .locals 4
    .param p1, "callId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 915
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "getVideoCallProvider"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 917
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    const-string v1, "GoogleImsService"

    if-eqz v0, :cond_2

    .line 921
    const/4 v0, 0x0

    .line 922
    .local v0, "provider":Lcom/android/ims/internal/IImsVideoCallProvider;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getVideoCallProvider with callId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    invoke-virtual {p0, p1}, Lcom/google/ims/GoogleImsService;->getCallSession(I)Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v2

    .line 926
    .local v2, "callsession":Lcom/google/ims/ImsCallSessionImpl;
    if-eqz v2, :cond_0

    .line 927
    invoke-virtual {p0, p1}, Lcom/google/ims/GoogleImsService;->getCallSession(I)Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/ims/ImsCallSessionImpl;->getVideoCallProvider()Lcom/android/ims/internal/IImsVideoCallProvider;

    move-result-object v0

    .line 930
    :cond_0
    if-eqz v0, :cond_1

    .line 935
    return-object v0

    .line 931
    :cond_1
    const-string v3, "getVideoCallProvider: no video provider"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    new-instance v1, Landroid/os/RemoteException;

    invoke-direct {v1}, Landroid/os/RemoteException;-><init>()V

    throw v1

    .line 918
    .end local v0    # "provider":Lcom/android/ims/internal/IImsVideoCallProvider;
    .end local v2    # "callsession":Lcom/google/ims/ImsCallSessionImpl;
    :cond_2
    const-string v0, "ImsService init fail"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public hasConferenceHost()Z
    .locals 1

    .line 966
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mConferenceHost:Lcom/google/ims/ImsCallSessionImpl;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isConnected(III)Z
    .locals 3
    .param p1, "serviceId"    # I
    .param p2, "serviceType"    # I
    .param p3, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "isConnected"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 268
    const/4 v0, 0x1

    return v0

    .line 270
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public isInitialMerge()Z
    .locals 1

    .line 974
    iget-boolean v0, p0, Lcom/google/ims/GoogleImsService;->mIsInitialMerge:Z

    return v0
.end method

.method public isOpened(I)Z
    .locals 3
    .param p1, "serviceId"    # I

    .line 282
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "isOpened"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isUtEnabled(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 940
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string v2, "isUtEnabled"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 941
    const/4 v0, 0x0

    .line 942
    .local v0, "isUtEnabled":Z
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mUtServiceModule:Lcom/sec/internal/ims/ss/UtServiceModule;

    if-eqz v1, :cond_0

    .line 943
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isUtEnabled(I)Z

    move-result v0

    .line 946
    :cond_0
    return v0
.end method

.method public onCallClosed(I)V
    .locals 2
    .param p1, "callIdInt"    # I

    .line 1203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCallClosed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mCallSessionList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1205
    return-void
.end method

.method public onSmsReady(I)V
    .locals 4
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 887
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "onSmsReady"

    const-string v2, "android.permission.ACCESS_IMS_CALL_SERVICE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 888
    const-string v0, "GoogleImsService"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    new-instance v1, Lcom/google/ims/ImsSmsImpl;

    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/ims/GoogleImsService;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    invoke-direct {v1, v2, p1, v3}, Lcom/google/ims/ImsSmsImpl;-><init>(Landroid/content/Context;ILandroid/telephony/ims/aidl/IImsSmsListener;)V

    aput-object v1, v0, p1

    .line 890
    return-void
.end method

.method public open(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "serviceClass"    # I
    .param p3, "incomingCallIntent"    # Landroid/app/PendingIntent;
    .param p4, "listener"    # Lcom/android/ims/internal/IImsRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 186
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "open"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "open GoogleImsService sevice class "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " with phone #"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    if-eqz p3, :cond_3

    if-eqz p4, :cond_3

    .line 193
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v0, :cond_2

    .line 197
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/google/ims/-$$Lambda$GoogleImsService$BXNejVS9_xj3Hn7l19bpmwymNOI;

    invoke-direct {v2, p2, p1}, Lcom/google/ims/-$$Lambda$GoogleImsService$BXNejVS9_xj3Hn7l19bpmwymNOI;-><init>(II)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 199
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    sget-object v2, Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;->INSTANCE:Lcom/google/ims/-$$Lambda$GoogleImsService$PNZYbDcijQe7CDlgC8Md7OFCm_M;

    invoke-virtual {v0, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    invoke-direct {p0}, Lcom/google/ims/GoogleImsService;->getIncreasedServiceId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 201
    .local v0, "serviceId":I
    new-instance v2, Lcom/google/ims/internal/ServiceProfile;

    invoke-direct {v2, p1, p2, p3, p4}, Lcom/google/ims/internal/ServiceProfile;-><init>(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)V

    .line 203
    .local v2, "newServiceProfile":Lcom/google/ims/internal/ServiceProfile;
    sget-object v3, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    const/16 v3, 0x3e8

    invoke-static {v3}, Lcom/google/ims/internal/DataTypeConvertor;->convertToGoogleImsReason(I)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v3

    invoke-interface {p4, v3}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationDisconnected(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 208
    const/4 v3, 0x1

    if-ne p2, v3, :cond_1

    .line 209
    iget-object v3, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    aget-object v3, v3, p1

    invoke-direct {p0, v3}, Lcom/google/ims/GoogleImsService;->convertCapaToFeature(Landroid/telephony/ims/feature/ImsFeature$Capabilities;)[I

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {p4, p2, v3, v4}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationFeatureCapabilityChanged(I[I[I)V

    .line 212
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 213
    .local v3, "registrationList":[Lcom/sec/ims/ImsRegistration;
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty([Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 214
    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    aget-object v6, v3, v5

    .line 215
    .local v6, "reg":Lcom/sec/ims/ImsRegistration;
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v7

    if-ne v7, p1, :cond_0

    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 216
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "open notify already registered phoneId:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v7

    invoke-static {v7}, Lcom/google/ims/GoogleImsService;->getRegistrationTech(I)I

    move-result v7

    invoke-interface {p4, v7}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationConnectedWithRadioTech(I)V

    .line 219
    invoke-direct {p0, p1, v6}, Lcom/google/ims/GoogleImsService;->isOwnUrisChanged(ILcom/sec/ims/ImsRegistration;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 220
    iget-object v7, p0, Lcom/google/ims/GoogleImsService;->mOwnUris:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Landroid/net/Uri;

    invoke-interface {p4, v7}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationAssociatedUriChanged([Landroid/net/Uri;)V

    .line 214
    .end local v6    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 227
    .end local v3    # "registrationList":[Lcom/sec/ims/ImsRegistration;
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "open GoogleImsService with service ID "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    return v0

    .line 194
    .end local v0    # "serviceId":I
    .end local v2    # "newServiceProfile":Lcom/google/ims/internal/ServiceProfile;
    :cond_2
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0

    .line 190
    :cond_3
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public prepareComposerDataBundle(Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 3
    .param p1, "cBundle"    # Landroid/os/Bundle;

    .line 1586
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1587
    .local v0, "callExtras":Landroid/os/Bundle;
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 1588
    const-string v1, "importance"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1589
    nop

    .line 1590
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 1589
    const-string v2, "EXTRA_CALL_IMPORTANCE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1594
    :cond_0
    const-string v1, "image"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1595
    nop

    .line 1596
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1595
    const-string v2, "EXTRA_CALL_IMAGE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1600
    :cond_1
    const-string/jumbo v1, "subject"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1601
    nop

    .line 1602
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1601
    const-string v2, "EXTRA_CALL_SUBJECT"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1606
    :cond_2
    const-string v1, "longitude"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1607
    nop

    .line 1608
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1607
    const-string v2, "EXTRA_CALL_LONGITUDE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1611
    :cond_3
    const-string v1, "latitude"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1612
    nop

    .line 1613
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1612
    const-string v2, "EXTRA_CALL_LATITUDE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1616
    :cond_4
    const-string/jumbo v1, "radius"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1617
    nop

    .line 1618
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1617
    const-string v2, "EXTRA_CALL_RADIUS"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1622
    :cond_5
    return-object v0
.end method

.method public putConferenceState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "callId"    # I
    .param p2, "user"    # Ljava/lang/String;
    .param p3, "endPoint"    # Ljava/lang/String;
    .param p4, "status"    # Ljava/lang/String;

    .line 986
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 987
    .local v0, "confState":Landroid/os/Bundle;
    const-string/jumbo v1, "user"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 988
    const-string v1, "endpoint"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    const-string/jumbo v1, "status"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 991
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    return-void
.end method

.method public putConferenceStateList(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "userId"    # I
    .param p2, "callId"    # I
    .param p3, "user"    # Ljava/lang/String;
    .param p4, "endPoint"    # Ljava/lang/String;
    .param p5, "status"    # Ljava/lang/String;

    .line 995
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 996
    .local v0, "confState":Landroid/os/Bundle;
    const-string/jumbo v1, "user"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 997
    const-string v1, "endpoint"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 998
    const-string/jumbo v1, "status"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 999
    const-string v1, "callId"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1001
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1002
    return-void
.end method

.method public removeConferenceState(I)V
    .locals 2
    .param p1, "callId"    # I

    .line 1005
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1006
    return-void
.end method

.method public sendPublishDialog(ILcom/android/internal/telephony/PublishDialog;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "publishDialog"    # Lcom/android/internal/telephony/PublishDialog;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 796
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "sendPublishDialog"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 797
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v0, :cond_0

    .line 801
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendPublishDialog(ILcom/android/internal/telephony/PublishDialog;)V

    .line 802
    return-void

    .line 798
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public sendRpSmma(ILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "smsc"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 894
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "sendRpSmma"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 895
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendRpSmma["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]:smsc "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v1, v0, p1

    if-eqz v1, :cond_0

    .line 899
    aget-object v0, v0, p1

    invoke-virtual {v0, p1, p2}, Lcom/google/ims/ImsSmsImpl;->sendRpSmma(ILjava/lang/String;)V

    .line 900
    return-void

    .line 897
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public sendSms(IIILjava/lang/String;Ljava/lang/String;Z[B)V
    .locals 14
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "messageRef"    # I
    .param p4, "format"    # Ljava/lang/String;
    .param p5, "smsc"    # Ljava/lang/String;
    .param p6, "isRetry"    # Z
    .param p7, "pdu"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 822
    move v7, p1

    move-object v8, p0

    iget-object v0, v8, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "sendSms"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 823
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendSms["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]: token "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p2

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " format "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v10, p4

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " messageRef "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v11, p3

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " isRetry "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, p6

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " smsc "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p5

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 825
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v2, v0, v7

    if-eqz v2, :cond_0

    .line 830
    aget-object v0, v0, v7

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p7

    invoke-virtual/range {v0 .. v6}, Lcom/google/ims/ImsSmsImpl;->sendSms(IIILjava/lang/String;Ljava/lang/String;[B)V

    .line 831
    return-void

    .line 826
    :cond_0
    const-string v0, "mSmsImpl is null"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public setConferenceHost(Lcom/google/ims/ImsCallSessionImpl;)V
    .locals 1
    .param p1, "hostSession"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 954
    iput-object p1, p0, Lcom/google/ims/GoogleImsService;->mConferenceHost:Lcom/google/ims/ImsCallSessionImpl;

    .line 956
    if-nez p1, :cond_0

    .line 957
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 959
    :cond_0
    return-void
.end method

.method public setInitialMerge(Z)V
    .locals 0
    .param p1, "initialMerge"    # Z

    .line 970
    iput-boolean p1, p0, Lcom/google/ims/GoogleImsService;->mIsInitialMerge:Z

    .line 971
    return-void
.end method

.method public setRegistrationListener(ILcom/android/ims/internal/IImsRegistrationListener;)V
    .locals 3
    .param p1, "serviceId"    # I
    .param p2, "listener"    # Lcom/android/ims/internal/IImsRegistrationListener;

    .line 290
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "setRegistrationListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 293
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    .line 294
    .local v0, "service":Lcom/google/ims/internal/ServiceProfile;
    invoke-virtual {v0, p2}, Lcom/google/ims/internal/ServiceProfile;->setRegistrationListener(Lcom/android/ims/internal/IImsRegistrationListener;)V

    .line 295
    sget-object v1, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    .end local v0    # "service":Lcom/google/ims/internal/ServiceProfile;
    :cond_0
    return-void
.end method

.method public setRetryCount(III)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "token"    # I
    .param p3, "retryCount"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 835
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "sendSms"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setRetryCount["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]: token "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " retryCount "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 837
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsImpl:[Lcom/google/ims/ImsSmsImpl;

    aget-object v2, v0, p1

    if-eqz v2, :cond_0

    .line 841
    aget-object v0, v0, p1

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/ims/ImsSmsImpl;->setRetryCount(III)V

    .line 842
    return-void

    .line 838
    :cond_0
    const-string v0, "mSmsImpl is null"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public setSecImsMmTelEventListener(ILcom/android/ims/internal/ISecImsMmTelEventListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/android/ims/internal/ISecImsMmTelEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 812
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "setSecImsMmTelEventListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 813
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mSecMmtelListener:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 814
    return-void
.end method

.method public setServiceUrn(Ljava/lang/String;)V
    .locals 0
    .param p1, "mServiceUrn"    # Ljava/lang/String;

    .line 982
    iput-object p1, p0, Lcom/google/ims/GoogleImsService;->mServiceUrn:Ljava/lang/String;

    .line 983
    return-void
.end method

.method public setSmsListener(ILandroid/telephony/ims/aidl/IImsSmsListener;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Landroid/telephony/ims/aidl/IImsSmsListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 875
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "setSmsListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 876
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setSmsListener ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsListenerList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 878
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsListenerList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/aidl/IImsSmsListener;

    iput-object v0, p0, Lcom/google/ims/GoogleImsService;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    goto :goto_0

    .line 880
    :cond_0
    iput-object p2, p0, Lcom/google/ims/GoogleImsService;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    .line 881
    sget-object v0, Lcom/google/ims/GoogleImsService;->mSmsListenerList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mSmsListener:Landroid/telephony/ims/aidl/IImsSmsListener;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 883
    :goto_0
    return-void
.end method

.method public setTtyMode(II)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 725
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "setTtyMode"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 727
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v0, :cond_0

    .line 731
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setTtyMode(II)V

    .line 732
    return-void

    .line 728
    :cond_0
    const-string v0, "GoogleImsService"

    const-string v1, "ImsService init fail"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public setUiTTYMode(IILandroid/os/Message;)V
    .locals 4
    .param p1, "serviceId"    # I
    .param p2, "uiTtyMode"    # I
    .param p3, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 710
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "setUiTTYMode"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    sget-object v0, Lcom/google/ims/GoogleImsService;->mServiceList:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/ims/internal/ServiceProfile;

    .line 713
    .local v0, "service":Lcom/google/ims/internal/ServiceProfile;
    invoke-virtual {v0}, Lcom/google/ims/internal/ServiceProfile;->getPhoneId()I

    move-result v1

    .line 715
    .local v1, "phoneId":I
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v2, :cond_0

    .line 719
    invoke-virtual {v2, v1, p2, p3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setUiTTYMode(IILandroid/os/Message;)V

    .line 720
    return-void

    .line 716
    :cond_0
    const-string v2, "GoogleImsService"

    const-string v3, "ImsService init fail"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    new-instance v2, Landroid/os/RemoteException;

    invoke-direct {v2}, Landroid/os/RemoteException;-><init>()V

    throw v2
.end method

.method public startLocalRingBackTone(III)I
    .locals 3
    .param p1, "streamType"    # I
    .param p2, "volume"    # I
    .param p3, "toneType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 768
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "startLocalRingBackTone"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 769
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v0, :cond_0

    .line 772
    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->startLocalRingBackTone(III)I

    move-result v0

    return v0

    .line 770
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public stopLocalRingBackTone()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 777
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "stopLocalRingBackTone"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 778
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-eqz v0, :cond_0

    .line 781
    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->stopLocalRingBackTone()I

    move-result v0

    return v0

    .line 779
    :cond_0
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public triggerAutoConfigurationForApp(I)V
    .locals 3
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 806
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "triggerAutoConfigurationForApp"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->triggerAutoConfigurationForApp(I)V

    .line 808
    return-void
.end method

.method public turnOffIms(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 684
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "turnOffIms"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 685
    return-void
.end method

.method public turnOnIms(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 679
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_IMS_CALL_SERVICE"

    const-string/jumbo v2, "turnOnIms"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 680
    return-void
.end method

.method public updateCapabilities(ILandroid/telephony/ims/feature/ImsFeature$Capabilities;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "capabilities"    # Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    .line 1174
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    aget-object v0, v0, p1

    invoke-virtual {v0, p2}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Capaiblities changed to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GoogleImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1176
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    invoke-virtual {p2}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->copy()Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    move-result-object v1

    aput-object v1, v0, p1

    .line 1177
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsNotifier:Lcom/google/ims/GoogleImsService$ImsNotifier;

    invoke-virtual {v0, p1}, Lcom/google/ims/GoogleImsService$ImsNotifier;->notifyFeatureCapableChanged(I)V

    .line 1179
    :cond_0
    return-void
.end method

.method public updateCapabilities(I[I[Z)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "capabilities"    # [I
    .param p3, "capables"    # [Z

    .line 1182
    const/4 v0, 0x0

    .line 1184
    .local v0, "capabilityUpdated":Z
    const/4 v1, 0x0

    .local v1, "capability":I
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_2

    .line 1185
    aget-boolean v2, p3, v1

    iget-object v3, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    aget-object v3, v3, p1

    aget v4, p2, v1

    invoke-virtual {v3, v4}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->isCapable(I)Z

    move-result v3

    if-eq v2, v3, :cond_1

    .line 1186
    aget-boolean v2, p3, v1

    if-eqz v2, :cond_0

    .line 1187
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    aget-object v2, v2, p1

    aget v3, p2, v1

    invoke-virtual {v2, v3}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->addCapabilities(I)V

    goto :goto_1

    .line 1189
    :cond_0
    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    aget-object v2, v2, p1

    aget v3, p2, v1

    invoke-virtual {v2, v3}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->removeCapabilities(I)V

    .line 1192
    :goto_1
    const/4 v0, 0x1

    .line 1184
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1196
    .end local v1    # "capability":I
    :cond_2
    if-eqz v0, :cond_3

    .line 1197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Capaiblities changed to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/google/ims/GoogleImsService;->mCapabilities:[Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "GoogleImsService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1198
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsNotifier:Lcom/google/ims/GoogleImsService$ImsNotifier;

    invoke-virtual {v1, p1}, Lcom/google/ims/GoogleImsService$ImsNotifier;->notifyFeatureCapableChanged(I)V

    .line 1200
    :cond_3
    return-void
.end method

.method public updateParticipant(ILjava/lang/String;)V
    .locals 6
    .param p1, "callId"    # I
    .param p2, "status"    # Ljava/lang/String;

    .line 1096
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v4, p2

    invoke-virtual/range {v0 .. v5}, Lcom/google/ims/GoogleImsService;->updateParticipant(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1097
    return-void
.end method

.method public updateParticipant(ILjava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "callId"    # I
    .param p2, "status"    # Ljava/lang/String;
    .param p3, "disconnectCause"    # Ljava/lang/String;

    .line 1100
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/google/ims/GoogleImsService;->updateParticipant(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1101
    return-void
.end method

.method public updateParticipant(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "callId"    # I
    .param p2, "user"    # Ljava/lang/String;
    .param p3, "endPoint"    # Ljava/lang/String;
    .param p4, "status"    # Ljava/lang/String;
    .param p5, "disconnectCause"    # Ljava/lang/String;

    .line 1104
    iget-object v0, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    .line 1106
    .local v0, "confState":Landroid/os/Bundle;
    if-eqz v0, :cond_4

    .line 1107
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1108
    const-string/jumbo v1, "user"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1111
    :cond_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1112
    const-string v1, "endpoint"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1115
    :cond_1
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1116
    const-string/jumbo v1, "status"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1119
    :cond_2
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "disconnectCause"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1120
    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1123
    :cond_3
    iget-object v1, p0, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->replace(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1125
    :cond_4
    return-void
.end method

.method public updateSecConferenceInfo(Landroid/telephony/ims/ImsCallProfile;)V
    .locals 16
    .param p1, "callProfile"    # Landroid/telephony/ims/ImsCallProfile;

    .line 1019
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v3, v0

    .line 1020
    .local v3, "newSecConferenceInfo":Landroid/os/Bundle;
    iget-object v0, v2, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    const-string/jumbo v4, "secConferenceInfo"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    .line 1022
    .local v5, "oldSecConferenceInfo":Landroid/os/Bundle;
    iget-object v0, v1, Lcom/google/ims/GoogleImsService;->mImsConferenceState:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/util/Map$Entry;

    .line 1023
    .local v7, "conference":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/os/Bundle;>;"
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/Integer;

    .line 1024
    .local v8, "callId":Ljava/lang/Integer;
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/os/Bundle;

    .line 1025
    .local v9, "newValue":Landroid/os/Bundle;
    const/4 v0, 0x0

    .line 1027
    .local v0, "oldValue":Landroid/os/Bundle;
    if-eqz v5, :cond_1

    .line 1028
    invoke-virtual {v5}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1029
    .local v11, "oldCallId":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 1030
    invoke-virtual {v5, v11}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 1031
    move-object v10, v0

    goto :goto_2

    .line 1033
    .end local v11    # "oldCallId":Ljava/lang/String;
    :cond_0
    goto :goto_1

    .line 1036
    :cond_1
    move-object v10, v0

    .end local v0    # "oldValue":Landroid/os/Bundle;
    .local v10, "oldValue":Landroid/os/Bundle;
    :goto_2
    const-string v11, "GoogleImsService"

    if-eqz v10, :cond_2

    .line 1037
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Update participant #"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1038
    invoke-virtual {v10, v9}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 1040
    invoke-virtual {v8}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto/16 :goto_5

    .line 1042
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Add participant #"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1043
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/google/ims/GoogleImsService;->getCallSession(I)Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v0

    .line 1044
    .local v0, "session":Lcom/google/ims/ImsCallSessionImpl;
    const-string v12, "callId"

    invoke-virtual {v9, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 1045
    .local v12, "origCallId":I
    if-lez v12, :cond_3

    .line 1046
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "group call session has multi participants"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1047
    invoke-virtual {v1, v12}, Lcom/google/ims/GoogleImsService;->getCallSession(I)Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v0

    move-object v13, v0

    goto :goto_3

    .line 1045
    :cond_3
    move-object v13, v0

    .line 1050
    .end local v0    # "session":Lcom/google/ims/ImsCallSessionImpl;
    .local v13, "session":Lcom/google/ims/ImsCallSessionImpl;
    :goto_3
    if-eqz v13, :cond_6

    .line 1051
    invoke-virtual {v13}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v14

    .line 1052
    .local v14, "profile":Landroid/telephony/ims/ImsCallProfile;
    const-string v0, "cna"

    invoke-virtual {v14, v0}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v0, v15}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1053
    const/4 v15, 0x0

    .line 1055
    .local v15, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    :try_start_0
    iget-object v0, v1, Lcom/google/ims/GoogleImsService;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionByCallId(I)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v0

    .line 1056
    .local v0, "s":Lcom/sec/ims/volte2/IImsCallSession;
    if-eqz v0, :cond_4

    .line 1057
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v15, v1

    .line 1061
    .end local v0    # "s":Lcom/sec/ims/volte2/IImsCallSession;
    :cond_4
    goto :goto_4

    .line 1059
    :catch_0
    move-exception v0

    .line 1060
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1062
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4
    if-eqz v15, :cond_5

    invoke-virtual {v15}, Lcom/sec/ims/volte2/data/CallProfile;->getVerstat()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1063
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "secConferenceInfo <- VERSTAT : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lcom/sec/ims/volte2/data/CallProfile;->getVerstat()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1064
    invoke-virtual {v15}, Lcom/sec/ims/volte2/data/CallProfile;->getVerstat()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.samsung.telephony.extra.ims.VERSTAT"

    invoke-virtual {v9, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1066
    :cond_5
    invoke-virtual {v8}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v9}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1069
    .end local v7    # "conference":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Landroid/os/Bundle;>;"
    .end local v8    # "callId":Ljava/lang/Integer;
    .end local v9    # "newValue":Landroid/os/Bundle;
    .end local v10    # "oldValue":Landroid/os/Bundle;
    .end local v12    # "origCallId":I
    .end local v13    # "session":Lcom/google/ims/ImsCallSessionImpl;
    .end local v14    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local v15    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_6
    :goto_5
    move-object/from16 v1, p0

    goto/16 :goto_0

    .line 1071
    :cond_7
    iget-object v0, v2, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1072
    return-void
.end method
