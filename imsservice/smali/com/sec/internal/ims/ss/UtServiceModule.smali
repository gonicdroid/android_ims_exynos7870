.class public Lcom/sec/internal/ims/ss/UtServiceModule;
.super Lcom/sec/internal/ims/ServiceModuleBase;
.source "UtServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;,
        Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;,
        Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;
    }
.end annotation


# static fields
.field private static final CF_ACTION_ENABLE:I = 0x1

.field public static final CW_URL:Ljava/lang/String; = "/~~/simservs/communication-waiting"

.field public static final DIV_END_URL:Ljava/lang/String; = "%22%5D"

.field public static final DIV_NS_URL:Ljava/lang/String; = "xmlns(cp=urn:ietf:params:xml:ns:common-policy)"

.field public static final DIV_START_URL:Ljava/lang/String; = "/cp:ruleset/cp:rule%5B@id=%22"

.field public static final DIV_URL:Ljava/lang/String; = "/~~/simservs/communication-diversion"

.field public static final DIV_URL_SS:Ljava/lang/String; = "/~~/simservs/ss:communication-diversion"

.field private static final EVENT_SIM_READY:I = 0x4

.field private static final EVENT_TRIGGER_CONFIG:I = 0x1

.field public static final ICB_URL:Ljava/lang/String; = "/~~/simservs/incoming-communication-barring"

.field public static final ICB_URL_SS:Ljava/lang/String; = "/~~/simservs/ss:incoming-communication-barring"

.field private static final LOG_TAG:Ljava/lang/String; = "UtServiceModule"

.field private static final MAX_RETRY_SIM_SERV_DOC:I = 0x3

.field public static final NAME:Ljava/lang/String;

.field public static final NOREPLY_URL:Ljava/lang/String; = "/NoReplyTimer"

.field public static final OCB_URL:Ljava/lang/String; = "/~~/simservs/outgoing-communication-barring"

.field public static final OCB_URL_SS:Ljava/lang/String; = "/~~/simservs/ss:outgoing-communication-barring"

.field public static final OIP_URL:Ljava/lang/String; = "/~~/originating-identity-presentation"

.field public static final OIP_URL_SIMSERVS:Ljava/lang/String; = "/~~/simservs/originating-identity-presentation"

.field public static final OIR_URL:Ljava/lang/String; = "/~~/originating-identity-presentation-restriction"

.field public static final OIR_URL_SIMSERVS:Ljava/lang/String; = "/~~/simservs/originating-identity-presentation-restriction"

.field public static final REQUEST_SERVICE_URL:Ljava/lang/String; = "/simservs.xml"

.field public static final REQUEST_USER_URL:Ljava/lang/String; = "/simservs.ngn.etsi.org/users/"

.field public static final TIP_URL:Ljava/lang/String; = "/~~/terminating-identity-presentation"

.field public static final TIR_URL:Ljava/lang/String; = "/~~/terminating-identity-presentation-restriction"

.field private static final XCAP_ROOT_URI_PREF_IMSI:I = 0x2

.field private static final XCAP_ROOT_URI_PREF_MSISDN:I = 0x1

.field private static final XCAP_ROOT_URI_PREF_MSISDN_WITH_DOMAIN:I = 0x3

.field public static final XMLNS_CP_URL:Ljava/lang/String; = "xmlns(cp=urn:ietf:params:xml:ns:common-policy)"

.field public static final XMLNS_SS_URL:Ljava/lang/String; = "xmlns(ss=http://uri.etsi.org/ngn/params/xml/simservs/xcap)"

.field private static mCBIdCounter:I

.field private static mUtIdCounter:I


# instance fields
.field private isRetryingCreatePdn:Z

.field protected mCWDBChangeObserver:Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;

.field private mContext:Landroid/content/Context;

.field mImsSettingsObserver:Landroid/database/ContentObserver;

.field private mIsConfigured:[Z

.field private mIsEpdgAvailable:[Z

.field private mIsUtForceDisabled:[Z

.field protected mLastUri:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field protected final mLooper:Landroid/os/Looper;

.field mMnoUpdateObserver:Landroid/database/ContentObserver;

.field private final mNetworkStateListener:Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

.field public mNumberNDate:[Ljava/lang/String;

.field private mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

.field private mPdnIntentReceiver:Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;

.field private mSentSimServDoc:[Z

.field private mSentSimServDocCount:[I

.field private mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private mUtServiceHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private smUtMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 822
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 121
    const-class v0, Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/ss/UtServiceModule;->NAME:Ljava/lang/String;

    .line 126
    const/4 v0, 0x0

    sput v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtIdCounter:I

    .line 127
    sput v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCBIdCounter:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;

    .line 153
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;-><init>(Landroid/os/Looper;)V

    .line 123
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    .line 124
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    .line 125
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    .line 128
    const/4 v1, 0x2

    new-array v2, v1, [Z

    fill-array-data v2, :array_0

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsConfigured:[Z

    .line 129
    new-array v2, v1, [Z

    fill-array-data v2, :array_1

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsUtForceDisabled:[Z

    .line 130
    new-array v2, v1, [Z

    fill-array-data v2, :array_2

    iput-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDoc:[Z

    .line 131
    new-array v1, v1, [I

    fill-array-data v1, :array_3

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDocCount:[I

    .line 135
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 145
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnIntentReceiver:Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;

    .line 146
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v2, "UtServiceModule"

    const/16 v3, 0x14

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtServiceHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 147
    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCWDBChangeObserver:Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;

    .line 149
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    new-array v1, v1, [Z

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsEpdgAvailable:[Z

    .line 150
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->isRetryingCreatePdn:Z

    .line 994
    new-instance v1, Lcom/sec/internal/ims/ss/UtServiceModule$1;

    invoke-direct {v1, p0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$1;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mImsSettingsObserver:Landroid/database/ContentObserver;

    .line 1001
    new-instance v1, Lcom/sec/internal/ims/ss/UtServiceModule$2;

    invoke-direct {v1, p0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$2;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mMnoUpdateObserver:Landroid/database/ContentObserver;

    .line 1012
    new-instance v1, Lcom/sec/internal/ims/ss/UtServiceModule$3;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$3;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule;)V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mNetworkStateListener:Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    .line 155
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLooper:Landroid/os/Looper;

    .line 156
    iput-object p2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    .line 157
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 158
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v3, 0x4

    invoke-virtual {v2, p0, v3, v0}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 159
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 160
    :cond_0
    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x1t
        0x1t
    .end array-data

    nop

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/ss/UtServiceModule;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/ss/UtServiceModule;)[Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDoc:[Z

    return-object v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p1, "x1"    # I

    .line 120
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->checkXcapApn(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/util/SimpleEventLog;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtServiceHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/ss/UtServiceModule;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-boolean v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->isRetryingCreatePdn:Z

    return v0
.end method

.method static synthetic access$1502(Lcom/sec/internal/ims/ss/UtServiceModule;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p1, "x1"    # Z

    .line 120
    iput-boolean p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->isRetryingCreatePdn:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/ss/UtServiceModule;)[Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsUtForceDisabled:[Z

    return-object v0
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p1, "x1"    # I

    .line 120
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isVolteServiceRegistered(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/ss/UtServiceModule;)[Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsConfigured:[Z

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    return-object v0
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/ss/UtServiceModule;Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/internal/ims/imsservice/PdnController;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p1, "x1"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 120
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    return-object p1
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p1, "x1"    # I

    .line 120
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->needToGetSimservDocOnBootup(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/ss/UtServiceModule;Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p1, "x1"    # Lcom/sec/ims/ImsRegistration;

    .line 120
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getImpuOfType(Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/ss/UtServiceModule;I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/ss/UtServiceModule;
    .param p1, "x1"    # I

    .line 120
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    return-object v0
.end method

.method private checkSpecificPolicy(I)Z
    .locals 9
    .param p1, "phoneId"    # I

    .line 905
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 907
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 908
    .local v1, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfoByPhoneId(I)[Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    .line 909
    .local v2, "mRegiInfo":[Lcom/sec/ims/ImsRegistration;
    const/4 v3, 0x0

    if-eqz v2, :cond_4

    .line 910
    array-length v4, v2

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v2, v5

    .line 911
    .local v6, "regi":Lcom/sec/ims/ImsRegistration;
    const-string v7, "mmtel"

    invoke-virtual {v6, v7}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 912
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v7

    if-nez v7, :cond_3

    .line 913
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x1

    if-ne v0, v4, :cond_2

    .line 914
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v4

    const/16 v7, 0x12

    if-ne v4, v7, :cond_0

    .line 915
    return v5

    .line 916
    :cond_0
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getCurrentRat()I

    move-result v4

    const/16 v7, 0xd

    const-string v8, "UtServiceModule"

    if-eq v4, v7, :cond_1

    .line 917
    const-string v4, "Currently RAT is Not LTE for ATT USSI"

    invoke-static {v8, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    return v3

    .line 919
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v4

    sget-object v7, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v4, v7, :cond_2

    .line 920
    const-string v4, "VoPS is not supported for ATT USSI"

    invoke-static {v8, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 921
    return v3

    .line 924
    :cond_2
    return v5

    .line 910
    .end local v6    # "regi":Lcom/sec/ims/ImsRegistration;
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 929
    :cond_4
    return v3
.end method

.method private checkXcapApn(I)Z
    .locals 4
    .param p1, "phoneId"    # I

    .line 881
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 882
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isSoftphoneEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 883
    return v1

    .line 886
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v2

    const-string/jumbo v3, "xcap"

    if-eqz v2, :cond_2

    .line 887
    invoke-direct {p0, p1, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getEpdgApnExist(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 888
    return v1

    .line 891
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getMobileDataRegState(I)I

    move-result v2

    if-eqz v2, :cond_2

    .line 892
    const-string v1, "UtServiceModule"

    const-string v2, "checkXcapApn(): ePDG XCAP APN not exist. PS also not registered."

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 893
    const/4 v1, 0x0

    return v1

    .line 897
    :cond_2
    invoke-direct {p0, p1, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getApnExist(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 898
    return v1

    .line 899
    :cond_3
    const-string v2, "imsut"

    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getApnExist(ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 900
    return v1

    .line 901
    :cond_4
    const-string v1, "cbs"

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getApnExist(ILjava/lang/String;)Z

    move-result v1

    return v1
.end method

.method private createRequestId()I
    .locals 2

    .line 625
    sget v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtIdCounter:I

    const/16 v1, 0xff

    if-lt v0, v1, :cond_0

    .line 626
    const/4 v0, 0x0

    sput v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtIdCounter:I

    .line 628
    :cond_0
    sget v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtIdCounter:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtIdCounter:I

    .line 630
    sget v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtIdCounter:I

    return v0
.end method

.method private ctcOperator(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 797
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 799
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    .line 800
    const-string v1, "46003"

    return-object v1

    .line 801
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 802
    const-string v1, "45502"

    return-object v1

    .line 804
    :cond_1
    const/4 v1, 0x0

    return-object v1
.end method

.method private getApnExist(ILjava/lang/String;)Z
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "apntype"    # Ljava/lang/String;

    .line 828
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getApnExist(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UtServiceModule"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 829
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->ctcOperator(I)Ljava/lang/String;

    move-result-object v0

    .line 832
    .local v0, "operator":Ljava/lang/String;
    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 833
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v3

    .line 834
    .local v3, "subId":I
    sget-object v4, Landroid/provider/Telephony$Carriers;->SIM_APN_URI:Landroid/net/Uri;

    .line 835
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    .line 834
    invoke-static {v4, v5}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 837
    .local v4, "CONTENT_URI":Landroid/net/Uri;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "type like \'%"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "%\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 838
    .local v5, "selection":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v6

    if-le v6, v2, :cond_1

    .line 839
    if-ne p1, v2, :cond_0

    .line 840
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " AND current1 = 1"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 842
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " AND current = 1"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 845
    .end local v3    # "subId":I
    :cond_1
    :goto_0
    goto :goto_1

    .line 846
    .end local v4    # "CONTENT_URI":Landroid/net/Uri;
    .end local v5    # "selection":Ljava/lang/String;
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "numeric = \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'and (type LIKE \'%"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "%\')"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 847
    .restart local v5    # "selection":Ljava/lang/String;
    const-string v3, "content://telephony/carriers"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 850
    .restart local v4    # "CONTENT_URI":Landroid/net/Uri;
    :goto_1
    invoke-direct {p0, p1, v5, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryApnExist(ILjava/lang/String;Landroid/net/Uri;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 851
    return v2

    .line 854
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getApnExist(): There is no apntype="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 855
    const/4 v1, 0x0

    return v1
.end method

.method private getEpdgApnExist(ILjava/lang/String;)Z
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "apnType"    # Ljava/lang/String;

    .line 859
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 860
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMnoName()Ljava/lang/String;

    move-result-object v1

    .line 861
    .local v1, "mnoName":Ljava/lang/String;
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getEpdgApnExist(): mnoName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UtServiceModule"

    invoke-static {v3, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 863
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 864
    const-string v4, "getEpdgApnExist(): There is no mnoName"

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 865
    return v2

    .line 868
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mnoname = \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\' AND apnname = \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 869
    .local v4, "selection":Ljava/lang/String;
    const-string v5, "content://iwlansettings/todos"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 871
    .local v5, "CONTENT_URI":Landroid/net/Uri;
    invoke-direct {p0, p1, v4, v5}, Lcom/sec/internal/ims/ss/UtServiceModule;->queryApnExist(ILjava/lang/String;Landroid/net/Uri;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 872
    const/4 v2, 0x1

    return v2

    .line 875
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getEpdgApnExist(): There is no apntype="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, p1, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 877
    return v2
.end method

.method private getImpuOfType(Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;
    .locals 4
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 479
    if-eqz p1, :cond_2

    .line 480
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/NameAddr;

    .line 481
    .local v1, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v1}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v2

    sget-object v3, Lcom/sec/ims/util/ImsUri$UriType;->TEL_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v2, v3, :cond_0

    .line 482
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPublicId for ATT : registered IMPU = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    invoke-virtual {v1}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 482
    const-string v3, "UtServiceModule"

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 484
    invoke-virtual {v1}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    return-object v0

    .line 486
    .end local v1    # "addr":Lcom/sec/ims/util/NameAddr;
    :cond_0
    goto :goto_0

    .line 488
    :cond_1
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    return-object v0

    .line 490
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private getSetting(ILjava/lang/String;I)I
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "defaultVal"    # I

    .line 4436
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "defaultVal"    # Ljava/lang/String;

    .line 4440
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getSetting(ILjava/lang/String;Z)Z
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "defaultVal"    # Z

    .line 4432
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v0, p1, p2, p3}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 1
    .param p1, "phoneId"    # I

    .line 494
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->getUa(II)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    return-object v0
.end method

.method private getUa(II)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 8
    .param p1, "phoneId"    # I
    .param p2, "mdecType"    # I

    .line 499
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 500
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 503
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    const-string v2, "mmtel"

    invoke-virtual {v0, p1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByPhoneId(ILjava/lang/String;)[Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 504
    .local v2, "uaList":[Lcom/sec/internal/ims/imsservice/UserAgent;
    array-length v3, v2

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    aget-object v3, v2, v4

    if-nez v3, :cond_2

    .line 505
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v3, :cond_1

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v3, :cond_0

    goto :goto_0

    .line 508
    :cond_0
    const-string/jumbo v3, "ss"

    invoke-virtual {v0, p1, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByPhoneId(ILjava/lang/String;)[Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    goto :goto_1

    .line 506
    :cond_1
    :goto_0
    const-string/jumbo v3, "smsip"

    invoke-virtual {v0, p1, v3}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByPhoneId(ILjava/lang/String;)[Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v2

    .line 511
    :cond_2
    :goto_1
    array-length v3, v2

    if-nez v3, :cond_3

    .line 512
    const/4 v3, 0x0

    return-object v3

    .line 515
    :cond_3
    array-length v3, v2

    move v5, v4

    :goto_2
    if-ge v5, v3, :cond_6

    aget-object v6, v2, v5

    .line 516
    .local v6, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v6, :cond_4

    .line 517
    goto :goto_3

    .line 520
    :cond_4
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v7

    if-ne v7, p2, :cond_5

    .line 521
    return-object v6

    .line 515
    .end local v6    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_5
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 524
    :cond_6
    aget-object v3, v2, v4

    return-object v3
.end method

.method private getUtImpi(I)Ljava/lang/String;
    .locals 4
    .param p1, "phoneId"    # I

    .line 528
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 529
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v0, :cond_0

    .line 530
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 531
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v1, :cond_0

    .line 533
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 534
    .local v2, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v2, v1, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPrivateUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 537
    .end local v1    # "profile":Lcom/sec/ims/settings/ImsProfile;
    .end local v2    # "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    :cond_0
    const-string v1, ""

    return-object v1
.end method

.method private isPsRegistered(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 4412
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getMobileDataRegState(I)I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 4413
    return v1

    .line 4416
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4417
    return v1

    .line 4420
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private isVolteServiceRegistered(I)Z
    .locals 6
    .param p1, "phoneId"    # I

    .line 4394
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 4395
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 4396
    return v1

    .line 4398
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 4399
    .local v3, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v4

    const/16 v5, 0xf

    if-eq v4, v5, :cond_1

    .line 4400
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 4401
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v4

    if-nez v4, :cond_1

    .line 4402
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "task state is : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UtServiceModule"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4403
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/ImsRegistration;->hasVolteService()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v4, v5, :cond_1

    .line 4404
    const/4 v1, 0x1

    return v1

    .line 4407
    .end local v3    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    goto :goto_0

    .line 4408
    :cond_2
    return v1
.end method

.method private needToGetSimservDocOnBootup(I)Z
    .locals 5
    .param p1, "phoneId"    # I

    .line 933
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 934
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 962
    :cond_0
    return v2

    .line 935
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->isVoiceRoaming(I)Z

    move-result v1

    const-string v3, "UtServiceModule"

    if-eqz v1, :cond_2

    .line 936
    const-string v1, "needToGetSimservDocOnBootup : in roaming, querySimServDoc should not be called"

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 937
    return v2

    .line 940
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    if-eq p1, v1, :cond_3

    .line 941
    const-string v1, "needToGetSimservDocOnBootup : phoneId is not DDS"

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 942
    return v2

    .line 945
    :cond_3
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isUtEnabled(I)Z

    move-result v1

    if-nez v1, :cond_4

    .line 946
    const-string v1, "needToGetSimservDocOnBootup : Ut is not enabled"

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 947
    return v2

    .line 950
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDoc:[Z

    aget-boolean v1, v1, p1

    if-eqz v1, :cond_5

    .line 951
    const-string v1, "needToGetSimservDocOnBootup : querySimServDoc was done"

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 952
    return v2

    .line 955
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDocCount:[I

    aget v1, v1, p1

    const/4 v4, 0x3

    if-le v1, v4, :cond_6

    .line 956
    const-string v1, "needToGetSimservDocOnBootup : too many try. Stop to retry."

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 957
    return v2

    .line 960
    :cond_6
    const/4 v1, 0x1

    return v1
.end method

.method private onEpdgAvailabilityChanged(ZI)V
    .locals 3
    .param p1, "isEpdgAvailable"    # Z
    .param p2, "phoneId"    # I

    .line 665
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEpdgAvailabilityChanged: to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UtServiceModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 666
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsEpdgAvailable:[Z

    aput-boolean p1, v0, p2

    .line 668
    invoke-static {p2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 669
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsEpdgAvailable:[Z

    aget-boolean v1, v1, p2

    if-nez v1, :cond_0

    .line 670
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsEpdgAvailable:[Z

    aget-boolean v2, v2, p2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->handleEpdgAvailabilityChanged(Z)V

    .line 672
    :cond_0
    return-void
.end method

.method private queryApnExist(ILjava/lang/String;Landroid/net/Uri;)Z
    .locals 9
    .param p1, "phoneId"    # I
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "CONTENT_URI"    # Landroid/net/Uri;

    .line 809
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "UtServiceModule"

    if-nez v0, :cond_0

    .line 810
    const-string/jumbo v0, "queryApnExist(): There is no ImsContext"

    invoke-static {v2, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 811
    return v1

    .line 814
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, p3

    move-object v6, p2

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .local v0, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 816
    if-eqz v0, :cond_1

    .line 817
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-lez v4, :cond_1

    .line 818
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "queryApnExist "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 819
    const/4 v1, 0x1

    .line 822
    invoke-static {v3, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 819
    return v1

    .line 814
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/ss/UtServiceModule;
    .end local p1    # "phoneId":I
    .end local p2    # "selection":Ljava/lang/String;
    .end local p3    # "CONTENT_URI":Landroid/net/Uri;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 822
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/ss/UtServiceModule;
    .restart local p1    # "phoneId":I
    .restart local p2    # "selection":Ljava/lang/String;
    .restart local p3    # "CONTENT_URI":Landroid/net/Uri;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_1
    if-eqz v0, :cond_2

    invoke-static {v3, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 824
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_2
    return v1
.end method

.method private registerObserver()V
    .locals 4

    .line 987
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 988
    const-string v1, "content://com.sec.ims.settings/mno"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mMnoUpdateObserver:Landroid/database/ContentObserver;

    .line 987
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 990
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mImsSettingsObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 992
    return-void
.end method

.method private updateConfig(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 695
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 696
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setSrvDocAfterFlightModeOff(Z)V

    .line 697
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 698
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v1, :cond_0

    .line 699
    return-void

    .line 702
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 703
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->makeConfig(I)Lcom/sec/internal/ims/ss/UtConfigData;

    move-result-object v4

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->makeFeature(I)Lcom/sec/internal/ims/ss/UtFeatureData;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->updateConfig(Lcom/sec/internal/ims/ss/UtConfigData;Lcom/sec/internal/ims/ss/UtFeatureData;)V

    .line 704
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsConfigured:[Z

    const/4 v4, 0x1

    aput-boolean v4, v3, v0

    .line 706
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDoc:[Z

    aput-boolean v2, v3, v0

    .line 707
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDocCount:[I

    aput v2, v3, v0

    .line 709
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->needToGetSimservDocOnBootup(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 710
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getAirplaneModeStatus(Landroid/content/Context;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 711
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setSrvDocAfterFlightModeOff(Z)V

    goto :goto_0

    .line 713
    :cond_1
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->querySimServDoc(I)I

    goto :goto_0

    .line 717
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v2

    if-nez v2, :cond_3

    iget v2, p1, Landroid/os/Message;->what:I

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->hasMessages(ILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 718
    iget v2, p1, Landroid/os/Message;->what:I

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    const-wide/16 v3, 0x2710

    invoke-virtual {p0, v2, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 721
    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method protected createCBRequestId()I
    .locals 2

    .line 635
    sget v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCBIdCounter:I

    const/16 v1, 0xff

    if-lt v0, v1, :cond_0

    .line 636
    const/4 v0, 0x0

    sput v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCBIdCounter:I

    .line 638
    :cond_0
    sget v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCBIdCounter:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCBIdCounter:I

    .line 640
    sget v0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCBIdCounter:I

    return v0
.end method

.method public deRegisterForUtEvent(ILcom/sec/ims/ss/IImsUtEventListener;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/ss/IImsUtEventListener;

    .line 4366
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->deRegisterForUtEvent(Lcom/sec/ims/ss/IImsUtEventListener;)V

    .line 4367
    return-void
.end method

.method public dump()V
    .locals 2

    .line 4425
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

    const-string v1, "UtServiceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 4426
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 4427
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mUtServiceHistory:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 4428
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 4429
    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method protected getPublicId(I)Ljava/lang/String;
    .locals 9
    .param p1, "phoneId"    # I

    .line 564
    const/4 v0, 0x0

    .line 565
    .local v0, "impu":Ljava/lang/String;
    const/4 v1, 0x0

    .line 567
    .local v1, "impuUri":Lcom/sec/ims/util/ImsUri;
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    .line 568
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v2, :cond_0

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 571
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v4

    .line 572
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const-string v5, "UtServiceModule"

    if-eqz v4, :cond_2

    .line 573
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v6

    .line 574
    .local v6, "reg":Lcom/sec/ims/ImsRegistration;
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v7, :cond_1

    .line 575
    if-eqz v6, :cond_2

    .line 576
    invoke-direct {p0, v6}, Lcom/sec/internal/ims/ss/UtServiceModule;->getImpuOfType(Lcom/sec/ims/ImsRegistration;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 577
    if-eqz v1, :cond_2

    .line 578
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 581
    :cond_1
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v7, :cond_2

    .line 582
    if-eqz v6, :cond_2

    .line 583
    invoke-virtual {v6}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 584
    if-eqz v1, :cond_2

    .line 585
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getPublicId: registered IMPU="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 586
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 585
    invoke-static {v5, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 587
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 593
    .end local v6    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_2
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getimpi(I)Ljava/lang/String;

    move-result-object v6

    .line 594
    .local v6, "impi":Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v7

    if-lez v7, :cond_3

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq v3, v7, :cond_3

    .line 595
    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v7, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_3

    .line 596
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getPublicId: last registered IMPU="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    .line 597
    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 596
    invoke-static {v5, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 598
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLastUri:Ljava/util/Map;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 602
    :cond_3
    if-eqz v2, :cond_5

    .line 604
    const/4 v7, 0x0

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/imsservice/SimManager;->getImpuFromIsim(I)Ljava/lang/String;

    move-result-object v0

    .line 607
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 608
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpu()Ljava/lang/String;

    move-result-object v0

    .line 610
    :cond_4
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v7, :cond_5

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 611
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpuFromMsisdn()Ljava/lang/String;

    move-result-object v0

    .line 615
    :cond_5
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 616
    const-string v0, ""

    .line 617
    const-string v7, "There is no impu"

    invoke-static {v5, p1, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 620
    :cond_6
    return-object v0
.end method

.method public getServicesRequiring()[Ljava/lang/String;
    .locals 1

    .line 650
    const-string/jumbo v0, "ss"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getimpi(I)Ljava/lang/String;
    .locals 4
    .param p1, "phoneId"    # I

    .line 541
    const/4 v0, 0x0

    .line 542
    .local v0, "impi":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getUtImpi(I)Ljava/lang/String;

    move-result-object v0

    .line 544
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 545
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v1, :cond_1

    .line 546
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 547
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasIsim()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 548
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImpi()Ljava/lang/String;

    move-result-object v0

    .line 551
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 552
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpi()Ljava/lang/String;

    move-result-object v0

    .line 555
    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 556
    const-string v0, ""

    .line 557
    const-string v2, "UtServiceModule"

    const-string v3, "There is no impi"

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 559
    :cond_2
    return-object v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .line 646
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 676
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UtServiceModule"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 677
    invoke-super {p0, p1}, Lcom/sec/internal/ims/ServiceModuleBase;->handleMessage(Landroid/os/Message;)V

    .line 678
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_2

    .line 683
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 684
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v1, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 685
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_1
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 686
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/GbaHttpController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/httpclient/GbaHttpController;->clearLastAuthInfo()V

    .line 687
    goto :goto_2

    .line 689
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v2    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_2
    goto :goto_0

    .line 680
    :cond_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->updateConfig(Landroid/os/Message;)V

    .line 681
    nop

    .line 692
    :cond_4
    :goto_2
    return-void
.end method

.method public init()V
    .locals 5

    .line 164
    invoke-super {p0}, Lcom/sec/internal/ims/ServiceModuleBase;->init()V

    .line 165
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 166
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 167
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getPhoneCount()I

    move-result v0

    .line 168
    .local v0, "phoneCnt":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 169
    new-instance v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "UtMachine"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mLooper:Landroid/os/Looper;

    invoke-direct {v2, p0, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule;Ljava/lang/String;Landroid/os/Looper;)V

    .line 170
    .local v2, "utSm":Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    const-string v3, "UtServiceModule"

    const-string v4, "Init State Machine"

    invoke-static {v3, v1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 171
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->init(I)V

    .line 172
    invoke-virtual {v2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->start()V

    .line 173
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsEpdgAvailable:[Z

    const/4 v4, 0x0

    aput-boolean v4, v3, v1

    .line 175
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {p0, v4, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 168
    .end local v2    # "utSm":Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 177
    .end local v1    # "i":I
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->registerObserver()V

    .line 179
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mNetworkStateListener:Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->registerForNetworkState(Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;)V

    .line 180
    new-instance v1, Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule;Lcom/sec/internal/ims/ss/UtServiceModule$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnIntentReceiver:Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;

    .line 181
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 182
    .local v1, "pdnIntentfilter":Landroid/content/IntentFilter;
    sget-object v2, Lcom/sec/ims/extensions/TelephonyManagerExt;->ACTION_PRECISE_DATA_CONNECTION_STATE_CHANGED:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 183
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mPdnIntentReceiver:Lcom/sec/internal/ims/ss/UtServiceModule$PdnIntentReceiver;

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 184
    return-void
.end method

.method public isUssdEnabled(I)Z
    .locals 4
    .param p1, "phoneId"    # I

    .line 782
    const/4 v0, 0x0

    .line 783
    .local v0, "enabled":Z
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    .line 784
    const-string v2, "CS"

    const-string/jumbo v3, "ussd_domain_setting"

    invoke-static {v1, p1, v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 786
    .local v1, "policy":Ljava/lang/String;
    const-string v3, "PS"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "PSCS"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 788
    :cond_0
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 789
    const/4 v0, 0x0

    goto :goto_1

    .line 787
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->checkSpecificPolicy(I)Z

    move-result v0

    .line 792
    :cond_2
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isUssdEnabled with policy : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " enabled = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UtServiceModule"

    invoke-static {v3, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 793
    return v0
.end method

.method public isUtEnabled(I)Z
    .locals 11
    .param p1, "phoneId"    # I

    .line 724
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 726
    .local v0, "isUtStateMachineInit":Z
    :goto_0
    const-string v3, "UtServiceModule"

    if-nez v0, :cond_1

    .line 727
    const-string v1, "UtStateMachine is not initialized yet"

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 728
    return v2

    .line 731
    :cond_1
    iget-object v4, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsUtForceDisabled:[Z

    aget-boolean v4, v4, p1

    if-eqz v4, :cond_2

    .line 732
    const-string v1, "UtService is disabled"

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 733
    return v2

    .line 736
    :cond_2
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 737
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->GLOBE_PH:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_3

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->checkXcapApn(I)Z

    move-result v5

    if-nez v5, :cond_3

    .line 738
    const-string v1, "Doesn\'t have any XCAP apn"

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 739
    return v2

    .line 742
    :cond_3
    const/4 v2, 0x0

    .line 743
    .local v2, "enabled":Z
    const-string v5, ""

    .line 744
    .local v5, "policy":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v6

    const-string v7, "PS"

    const-string/jumbo v8, "ss_domain_setting"

    if-eqz v6, :cond_4

    .line 745
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    .line 746
    const-string v9, "-1"

    invoke-static {v6, p1, v8, v9}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    .line 748
    :cond_4
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    .line 749
    invoke-static {v6, p1, v8, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 752
    :goto_1
    invoke-virtual {v7, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "PS_ALWAYS"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_3

    .line 754
    :cond_5
    const-string v6, "PSCS"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "PS_ONLY_VOLTEREGIED"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_2

    .line 756
    :cond_6
    const-string v6, "PS_ONLY_PSREGIED"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 757
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isPsRegistered(I)Z

    move-result v2

    goto :goto_4

    .line 755
    :cond_7
    :goto_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isVolteServiceRegistered(I)Z

    move-result v2

    goto :goto_4

    .line 753
    :cond_8
    :goto_3
    const/4 v2, 0x1

    .line 760
    :cond_9
    :goto_4
    iget-object v6, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v6}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->isForbidden()Z

    move-result v6

    if-eqz v6, :cond_a

    .line 761
    const-string v6, "Ut Request is blocked by previous 403 Error"

    invoke-static {v3, p1, v6}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 762
    const/4 v2, 0x0

    .line 765
    :cond_a
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CTC:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v6, :cond_b

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->CTCMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v6, :cond_c

    .line 766
    :cond_b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "ril.ICC_TYPE"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 767
    .local v6, "iccType":Ljava/lang/String;
    const-string/jumbo v7, "ril.IsCSIM"

    invoke-static {v7}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 768
    .local v7, "isCsim":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "iccType : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " isCsim = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, p1, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 769
    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 770
    .local v8, "splitIsCsim":[Ljava/lang/String;
    const-string v9, "4"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    array-length v9, v8

    if-le v9, p1, :cond_c

    aget-object v9, v8, p1

    const-string v10, "0"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 771
    const-string v9, "RUIM did not support UT interface"

    invoke-static {v3, p1, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 772
    iget-object v9, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v9, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->setForce403Error(Z)V

    .line 773
    const/4 v2, 0x0

    .line 777
    .end local v6    # "iccType":Ljava/lang/String;
    .end local v7    # "isCsim":Ljava/lang/String;
    .end local v8    # "splitIsCsim":[Ljava/lang/String;
    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isUtEnabled with policy : "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " enabled = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 778
    return v2
.end method

.method protected makeConfig(I)Lcom/sec/internal/ims/ss/UtConfigData;
    .locals 9
    .param p1, "phoneId"    # I

    .line 187
    new-instance v0, Lcom/sec/internal/ims/ss/UtConfigData;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/UtConfigData;-><init>()V

    .line 188
    .local v0, "mConfig":Lcom/sec/internal/ims/ss/UtConfigData;
    const-string v1, ""

    const-string v2, "http_username"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->username:Ljava/lang/String;

    .line 189
    const-string v2, "http_password"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->passwd:Ljava/lang/String;

    .line 190
    const/4 v2, 0x0

    const-string/jumbo v3, "xcap_root_uri_pref"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;I)I

    move-result v3

    .line 191
    .local v3, "xcapUriPref":I
    const/4 v4, 0x1

    if-eq v3, v4, :cond_0

    const/4 v5, 0x2

    if-eq v3, v5, :cond_0

    const/4 v5, 0x3

    if-eq v3, v5, :cond_0

    .line 199
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    .line 200
    const-string v6, "auth_proxy_ip"

    invoke-static {v5, p1, v6, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/sec/internal/ims/ss/UtConfigData;->nafServer:Ljava/lang/String;

    .line 201
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    .line 202
    const-string v6, "bsf_ip"

    invoke-static {v5, p1, v6, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/sec/internal/ims/ss/UtConfigData;->bsfServer:Ljava/lang/String;

    goto :goto_0

    .line 195
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v5, p1}, Lcom/sec/internal/ims/ss/UtUtils;->getNAFDomain(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/sec/internal/ims/ss/UtConfigData;->nafServer:Ljava/lang/String;

    .line 196
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-static {v5, p1}, Lcom/sec/internal/ims/ss/UtUtils;->getBSFDomain(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/sec/internal/ims/ss/UtConfigData;->bsfServer:Ljava/lang/String;

    .line 197
    nop

    .line 206
    :goto_0
    const-string v5, "auth_proxy_port"

    invoke-direct {p0, p1, v5, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;I)I

    move-result v5

    iput v5, v0, Lcom/sec/internal/ims/ss/UtConfigData;->nafPort:I

    .line 207
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getPublicId(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/sec/internal/ims/ss/UtConfigData;->impu:Ljava/lang/String;

    .line 208
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getimpi(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/sec/internal/ims/ss/UtConfigData;->impi:Ljava/lang/String;

    .line 209
    const-string v5, "bsf_port"

    invoke-direct {p0, p1, v5, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->bsfPort:I

    .line 211
    const-string/jumbo v2, "user_agent"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->userAgent:Ljava/lang/String;

    .line 212
    const-string/jumbo v2, "xcap_root_uri"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xcapRootUri:Ljava/lang/String;

    .line 213
    const-string/jumbo v2, "xdm_user_agent"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    .line 214
    const-string/jumbo v1, "ro.build.PDA"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 215
    .local v1, "pdaVer":Ljava/lang/String;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v5, 0x8

    if-le v2, v5, :cond_1

    .line 216
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const-string v6, "[BUILD_VERSION_8_LETTER]"

    invoke-virtual {v2, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    .line 218
    :cond_1
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string/jumbo v5, "unknown"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "[PRODUCT_MODEL]"

    if-eqz v2, :cond_2

    .line 219
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    const-string/jumbo v6, "ro.product.base_model"

    invoke-static {v6}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    goto :goto_1

    .line 221
    :cond_2
    iget-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtConfigData;->xdmUserAgent:Ljava/lang/String;

    .line 224
    :goto_1
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 225
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TWM:Lcom/sec/internal/ims/util/Mno;

    const-string v6, "UtServiceModule"

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TSTAR:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->AIRTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VODAFONE_TURKEY:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->AVEA_TURKEY:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TURKCELL_TURKEY:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELENOR_SWE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->BTOP:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VIVA_KUWAIT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v5, :cond_4

    .line 229
    :cond_3
    const-string v5, "Set CWDB Change content observer"

    invoke-static {v6, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 230
    new-instance v5, Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;

    invoke-direct {v5, p0, p0}, Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;-><init>(Lcom/sec/internal/ims/ss/UtServiceModule;Landroid/os/Handler;)V

    iput-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCWDBChangeObserver:Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;

    .line 231
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string/jumbo v7, "volte_call_waiting"

    invoke-static {v7}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCWDBChangeObserver:Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;

    invoke-virtual {v5, v7, v4, v8}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 232
    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string/jumbo v7, "volte_call_waiting_slot2"

    invoke-static {v7}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mCWDBChangeObserver:Lcom/sec/internal/ims/ss/UtServiceModule$CWDBContentObserver;

    invoke-virtual {v5, v7, v4, v8}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 234
    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "makeConfig "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getPublicId(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 235
    return-object v0
.end method

.method protected makeFeature(I)Lcom/sec/internal/ims/ss/UtFeatureData;
    .locals 5
    .param p1, "phoneId"    # I

    .line 239
    new-instance v0, Lcom/sec/internal/ims/ss/UtFeatureData;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/UtFeatureData;-><init>()V

    .line 240
    .local v0, "mFeature":Lcom/sec/internal/ims/ss/UtFeatureData;
    const/4 v1, 0x0

    const-string/jumbo v2, "ss_support_tls"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->support_tls:Z

    .line 241
    const/4 v2, 0x1

    const-string/jumbo v3, "ss_select_mode"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isCFSingleElement:Z

    .line 242
    const-string/jumbo v3, "ss_cb_select_mode"

    invoke-direct {p0, p1, v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isCBSingleElement:Z

    .line 243
    invoke-direct {p0, p1, v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isCBSingleElement:Z

    .line 244
    const/16 v3, 0xff

    const-string/jumbo v4, "ss_support_media_type"

    invoke-direct {p0, p1, v4, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;I)I

    move-result v4

    if-eq v4, v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->support_media:Z

    .line 245
    const-string/jumbo v3, "ss_support_ss_element"

    invoke-direct {p0, p1, v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->support_ss:Z

    .line 246
    const-string/jumbo v3, "ss_support_simservs_retry"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->supportSimservsRetry:Z

    .line 247
    const-string/jumbo v3, "ss_cf_busy_ruleid"

    const-string v4, "call-diversion-busy-audio"

    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cfb:Ljava/lang/String;

    .line 248
    const-string/jumbo v3, "ss_cf_unconditional_ruleid"

    const-string v4, "call-diversion-unconditional"

    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cfu:Ljava/lang/String;

    .line 249
    const-string/jumbo v3, "ss_cf_no_answer_ruleId"

    const-string v4, "call-diversion-no-reply"

    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cfnr:Ljava/lang/String;

    .line 250
    const-string/jumbo v3, "ss_cf_not_reachable_ruleid"

    const-string v4, "call-diversion-not-reachable-audio"

    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cfnrc:Ljava/lang/String;

    .line 251
    const-string/jumbo v3, "ss_cf_not_logged_in_ruleid"

    const-string v4, "call-diversion-not-logged-in"

    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cfni:Ljava/lang/String;

    .line 252
    const-string v3, ""

    const-string/jumbo v4, "ss_icb_unconditional_ruleid"

    invoke-direct {p0, p1, v4, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cbbaic:Ljava/lang/String;

    .line 253
    const-string/jumbo v4, "ss_icb_roaming_ruleid"

    invoke-direct {p0, p1, v4, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cbbicwr:Ljava/lang/String;

    .line 254
    const-string/jumbo v3, "ss_403_csfb_until_reboot"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isBlockUntilReboot:Z

    .line 255
    const-string/jumbo v3, "ss_need_seperate_CFNL"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFNL:Z

    .line 256
    const-string/jumbo v3, "ss_need_seperate_CFNRy"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFNRY:Z

    .line 257
    const-string/jumbo v3, "ss_need_seperate_CFA"

    invoke-direct {p0, p1, v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFA:Z

    .line 258
    const-string/jumbo v3, "ss_is_need_get_first"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedFirstGet:Z

    .line 259
    const-string/jumbo v3, "ss_error_msg_display"

    invoke-direct {p0, p1, v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isErrorMsgDisplay:Z

    .line 260
    const-string/jumbo v3, "ss_disconnect_xcap_pdn"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isDisconnectXcapPdn:Z

    .line 261
    const/4 v3, 0x5

    const-string/jumbo v4, "ss_delay_disconnect_xcap_pdn"

    invoke-direct {p0, p1, v4, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x3e8

    iput v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->delay_disconnect_pdn:I

    .line 262
    const-string/jumbo v3, "ss_csfb_with_imserror"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isCsfbWithImserror:Z

    .line 263
    const-string/jumbo v3, "ss_select_ip_version"

    const-string v4, "default"

    invoke-direct {p0, p1, v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtUtils;->doConvertIpVersion(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->ip_version:I

    .line 264
    const-string/jumbo v3, "ss_insert_new_rule"

    invoke-direct {p0, p1, v3, v2}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->insertNewRule:Z

    .line 265
    const-string/jumbo v2, "ss_no_media_for_CB"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->noMediaForCB:Z

    .line 266
    const-string/jumbo v2, "ss_cf_set_all_media"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->setAllMediaCF:Z

    .line 267
    const-string/jumbo v2, "ss_cf_uri_type"

    const-string v3, "SIP"

    invoke-direct {p0, p1, v2, v3}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->cfUriType:Ljava/lang/String;

    .line 268
    const-string/jumbo v2, "ss_support_alternative_media_for_cb"

    invoke-direct {p0, p1, v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->getSetting(ILjava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->supportAlternativeMediaForCb:Z

    .line 270
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 271
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v3

    .line 272
    .local v3, "salesCode":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_1

    const-string v4, "CHM"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 273
    iput-boolean v1, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFNRY:Z

    .line 274
    iput-boolean v1, v0, Lcom/sec/internal/ims/ss/UtFeatureData;->isNeedSeperateCFNL:Z

    .line 277
    :cond_1
    return-object v0
.end method

.method public onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V
    .locals 2
    .param p1, "event"    # Lcom/sec/internal/ims/net/NetworkEvent;
    .param p2, "phoneId"    # I

    .line 657
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/ServiceModuleBase;->onNetworkChanged(Lcom/sec/internal/ims/net/NetworkEvent;I)V

    .line 658
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNetworkChanged to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UtServiceModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsEpdgAvailable:[Z

    aget-boolean v1, v1, p2

    if-eq v0, v1, :cond_0

    .line 660
    iget-boolean v0, p1, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgAvailable:Z

    invoke-direct {p0, v0, p2}, Lcom/sec/internal/ims/ss/UtServiceModule;->onEpdgAvailabilityChanged(ZI)V

    .line 662
    :cond_0
    return-void
.end method

.method public queryCLIP(I)I
    .locals 4
    .param p1, "phoneId"    # I

    .line 341
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 343
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > queryCLIP()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 345
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x6a

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(II)V

    .line 346
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 348
    return v0
.end method

.method public queryCLIR(I)I
    .locals 4
    .param p1, "phoneId"    # I

    .line 330
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 332
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > queryCLIR()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 334
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x6c

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(II)V

    .line 335
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 337
    return v0
.end method

.method public queryCOLP(I)I
    .locals 4
    .param p1, "phoneId"    # I

    .line 363
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 365
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > queryCOLP()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 367
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x6e

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(II)V

    .line 368
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 370
    return v0
.end method

.method public queryCOLR(I)I
    .locals 4
    .param p1, "phoneId"    # I

    .line 352
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 354
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > queryCOLR()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 356
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x70

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(II)V

    .line 357
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 359
    return v0
.end method

.method public queryCallBarring(III)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "cbType"    # I
    .param p3, "ssClass"    # I

    .line 309
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 311
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > queryCallBarring() cbType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ssClass = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 312
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/4 v2, 0x0

    invoke-static {v2, p2}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertCBType(ZI)I

    move-result v2

    invoke-direct {v1, v2, p2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(III)V

    .line 313
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 315
    return v0
.end method

.method public queryCallForward(IILjava/lang/String;)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "condition"    # I
    .param p3, "number"    # Ljava/lang/String;

    .line 319
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 321
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > queryCallForward() cfType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 323
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x64

    invoke-direct {v1, v2, p2, p3, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(IILjava/lang/String;I)V

    .line 324
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 326
    return v0
.end method

.method public queryCallWaiting(I)I
    .locals 4
    .param p1, "phoneId"    # I

    .line 298
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 300
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > queryCallWaiting()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 302
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x72

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(II)V

    .line 303
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 305
    return v0
.end method

.method public queryCapabilityStatus(I)Landroid/telephony/ims/feature/ImsFeature$Capabilities;
    .locals 2
    .param p1, "phoneId"    # I

    .line 4383
    new-instance v0, Landroid/telephony/ims/feature/ImsFeature$Capabilities;

    invoke-direct {v0}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;-><init>()V

    .line 4385
    .local v0, "capabilities":Landroid/telephony/ims/feature/ImsFeature$Capabilities;
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isUtEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4386
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/telephony/ims/feature/ImsFeature$Capabilities;->addCapabilities(I)V

    .line 4389
    :cond_0
    return-object v0
.end method

.method public querySimServDoc(I)I
    .locals 4
    .param p1, "phoneId"    # I

    .line 285
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 287
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > querySimServDoc()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 289
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mSentSimServDocCount:[I

    aget v2, v1, p1

    add-int/lit8 v2, v2, 0x1

    aput v2, v1, p1

    .line 291
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x74

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(II)V

    .line 292
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 294
    return v0
.end method

.method public registerForUtEvent(ILcom/sec/ims/ss/IImsUtEventListener;)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "listener"    # Lcom/sec/ims/ss/IImsUtEventListener;

    .line 4362
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->registerForUtEvent(Lcom/sec/ims/ss/IImsUtEventListener;)V

    .line 4363
    return-void
.end method

.method public setUtForceDisable(IZ)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "disabled"    # Z

    .line 966
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->mIsUtForceDisabled:[Z

    aput-boolean p2, v0, p1

    .line 967
    return-void
.end method

.method public updateCLIP(IZ)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "enable"    # Z

    .line 446
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 448
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > updateCLIP() enable = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 450
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x6b

    invoke-direct {v1, v2, p2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(IZI)V

    .line 451
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 453
    return v0
.end method

.method public updateCLIR(II)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "clirMode"    # I

    .line 435
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 437
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > updateCLIR() clirMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 439
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x6d

    invoke-direct {v1, v2, p2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(III)V

    .line 440
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 442
    return v0
.end method

.method public updateCOLP(IZ)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "enable"    # Z

    .line 468
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 470
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > updateCOLP() enable = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 472
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x6f

    invoke-direct {v1, v2, p2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(IZI)V

    .line 473
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 475
    return v0
.end method

.method public updateCOLR(II)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "presentation"    # I

    .line 457
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 459
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > updateCOLR() presentation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 461
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x71

    invoke-direct {v1, v2, p2, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(III)V

    .line 462
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 464
    return v0
.end method

.method public updateCallBarring(IIIILjava/lang/String;[Ljava/lang/String;)I
    .locals 16
    .param p1, "phoneId"    # I
    .param p2, "cbType"    # I
    .param p3, "action"    # I
    .param p4, "ssClass"    # I
    .param p5, "password"    # Ljava/lang/String;
    .param p6, "barrList"    # [Ljava/lang/String;

    .line 374
    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v9, p3

    move/from16 v10, p4

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v11

    .line 375
    .local v11, "rId":I
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v12

    .line 376
    .local v12, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isEngMode()Z

    move-result v2

    const-string v3, " ssClass = "

    const-string v4, " ssMode = "

    const-string v5, " > updateCallBarring() cbType = "

    const-string v6, "#IMSUT: "

    const-string v7, "UtServiceModule"

    if-eqz v2, :cond_0

    .line 377
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " password = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p5

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 380
    :cond_0
    move-object/from16 v13, p5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 384
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v12, v2, :cond_1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_1

    .line 385
    const/4 v1, 0x1

    move v14, v1

    .end local p2    # "cbType":I
    .local v1, "cbType":I
    goto :goto_1

    .line 387
    .end local v1    # "cbType":I
    .restart local p2    # "cbType":I
    :cond_1
    move v14, v1

    .end local p2    # "cbType":I
    .local v14, "cbType":I
    :goto_1
    new-instance v15, Lcom/sec/internal/ims/ss/UtProfile;

    const/4 v1, 0x1

    invoke-static {v1, v14}, Lcom/sec/internal/ims/ss/UtUtils;->doconvertCBType(ZI)I

    move-result v2

    move-object v1, v15

    move v3, v14

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p6

    move v7, v11

    move-object/from16 v8, p5

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(IIII[Ljava/lang/String;ILjava/lang/String;)V

    .line 388
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    move-object/from16 v2, p0

    iget-object v3, v2, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 390
    return v11
.end method

.method public updateCallForward(IIILjava/lang/String;II)I
    .locals 17
    .param p1, "phoneId"    # I
    .param p2, "action"    # I
    .param p3, "condition"    # I
    .param p4, "number"    # Ljava/lang/String;
    .param p5, "serviceClass"    # I
    .param p6, "timeSeconds"    # I

    .line 395
    move/from16 v0, p1

    move/from16 v9, p3

    move-object/from16 v1, p4

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v10

    .line 396
    .local v10, "rId":I
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v11

    .line 397
    .local v11, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    const-string v3, "UtServiceModule"

    if-eq v11, v2, :cond_0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v11, v2, :cond_1

    :cond_0
    const/4 v2, 0x2

    if-ne v9, v2, :cond_1

    if-gtz p6, :cond_1

    .line 399
    const-string/jumbo v2, "updateCallForward() set timeSeconds as default: 20s"

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 400
    const/16 v2, 0x14

    move v12, v2

    .end local p6    # "timeSeconds":I
    .local v2, "timeSeconds":I
    goto :goto_0

    .line 403
    .end local v2    # "timeSeconds":I
    .restart local p6    # "timeSeconds":I
    :cond_1
    move/from16 v12, p6

    .end local p6    # "timeSeconds":I
    .local v12, "timeSeconds":I
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v11, v2, :cond_3

    invoke-static/range {p4 .. p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 404
    const-string v2, "For VAU, using format +61xxxxxx"

    invoke-static {v3, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 405
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x30

    const-string v5, "+61"

    if-ne v2, v4, :cond_2

    .line 406
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v13, v1

    .end local p4    # "number":Ljava/lang/String;
    .local v1, "number":Ljava/lang/String;
    goto :goto_1

    .line 408
    .end local v1    # "number":Ljava/lang/String;
    .restart local p4    # "number":Ljava/lang/String;
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v13, v1

    .end local p4    # "number":Ljava/lang/String;
    .restart local v1    # "number":Ljava/lang/String;
    goto :goto_1

    .line 412
    .end local v1    # "number":Ljava/lang/String;
    .restart local p4    # "number":Ljava/lang/String;
    :cond_3
    move-object v13, v1

    .end local p4    # "number":Ljava/lang/String;
    .local v13, "number":Ljava/lang/String;
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > updateCallForward() cfType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ssMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, p2

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ssClass = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v15, p5

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " noReplyTimer = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " number = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 416
    new-instance v16, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x65

    move-object/from16 v1, v16

    move/from16 v3, p2

    move/from16 v4, p3

    move-object v5, v13

    move/from16 v6, p5

    move v7, v12

    move v8, v10

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(IIILjava/lang/String;III)V

    .line 417
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    move-object/from16 v2, p0

    iget-object v3, v2, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 419
    return v10
.end method

.method public updateCallWaiting(IZI)I
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "enable"    # Z
    .param p3, "serviceClass"    # I

    .line 423
    invoke-direct {p0}, Lcom/sec/internal/ims/ss/UtServiceModule;->createRequestId()I

    move-result v0

    .line 425
    .local v0, "rId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#IMSUT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > updateCallWaiting() ssMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " ssClass = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 428
    new-instance v1, Lcom/sec/internal/ims/ss/UtProfile;

    const/16 v2, 0x73

    invoke-direct {v1, v2, p2, p3, v0}, Lcom/sec/internal/ims/ss/UtProfile;-><init>(IZII)V

    .line 429
    .local v1, "profile":Lcom/sec/internal/ims/ss/UtProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/ss/UtServiceModule;->smUtMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->query(Lcom/sec/internal/ims/ss/UtProfile;)V

    .line 431
    return v0
.end method

.method public updateCapabilities(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 4371
    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x4

    aput v2, v0, v1

    .line 4373
    .local v0, "capabilities":[I
    array-length v2, v0

    new-array v2, v2, [Z

    .line 4374
    .local v2, "capables":[Z
    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 4376
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->isUtEnabled(I)Z

    move-result v3

    aput-boolean v3, v2, v1

    .line 4378
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGoogleImsAdaptor()Lcom/google/ims/GoogleImsService;

    move-result-object v1

    invoke-virtual {v1, p1, v0, v2}, Lcom/google/ims/GoogleImsService;->updateCapabilities(I[I[Z)V

    .line 4379
    return-void
.end method
