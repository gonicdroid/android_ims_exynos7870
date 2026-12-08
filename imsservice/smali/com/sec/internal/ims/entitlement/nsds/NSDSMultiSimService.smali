.class public Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
.super Landroid/app/Service;
.source "NSDSMultiSimService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$ServiceHandler;
    }
.end annotation


# static fields
.field public static final ACTION_REMOVE_LINE_SUBSCRIPTION:Ljava/lang/String; = "com.sec.vsim.ericssonnsds.ACTION_REMOVE_LINE_SUBSCRIPTION"

.field public static final ACTION_START_NSDS_MULTISIM_SERVICE:Ljava/lang/String; = "com.sec.vsim.ericssonnsds.START_NSDS_MULTISIM_SERVICE"

.field public static final EVT_ACTIVATE_ALL_VIRTUAL_LINES:I = 0xcb

.field public static final EVT_ACTIVATE_LINE:I = 0xc9

.field public static final EVT_ACTIVATE_SIM_DEVICE:I = 0xc8

.field public static final EVT_AUTHORIZE_MSISDN:I = 0xd1

.field public static final EVT_CANCEL_MSISDN_AUTHORIZATION:I = 0xd3

.field public static final EVT_CREATE_TMOBILE_ID:I = 0xd2

.field public static final EVT_DEACTIVATE_ALL_VIRTUAL_LINES:I = 0xcc

.field public static final EVT_DEACTIVATE_LINE:I = 0xca

.field public static final EVT_DEACTIVATE_SIM_DEVICE:I = 0xda

.field public static final EVT_GET_TRN:I = 0xde

.field public static final EVT_INITIALIZE:I = 0xc7

.field public static final EVT_LOGIN_WITH_MSISDN:I = 0xd0

.field public static final EVT_OPEN_CREATE_ACCOUNT_PAGE:I = 0xd8

.field public static final EVT_OPEN_LOGIN_PAGE:I = 0xce

.field public static final EVT_REFRESH_SIT:I = 0xd7

.field public static final EVT_REGISTER_EVENT_MESSENGER:I = 0xdf

.field public static final EVT_REPROVISION_LINE:I = 0xcf

.field public static final EVT_RETRIEVE_AKA_TOKEN:I = 0xe1

.field public static final EVT_UNREGISTER_EVENT_MESSENGER:I = 0xe0

.field public static final EVT_UPDATE_ACCESS_STEERING:I = 0xcd

.field public static final EVT_UPDATE_DEVICE_NAME:I = 0xd6

.field public static final EVT_UPDATE_E911_ADDRESS:I = 0xd9

.field public static final EVT_UPDATE_ENTITLEMENT_URL:I = 0xd4

.field public static final EVT_UPDATE_LINE_NAME:I = 0xd5

.field public static final EVT_VOWIFI_TOGGLE_OFF:I = 0xdd

.field public static final EVT_VOWIFI_TOGGLE_ON:I = 0xdc

.field private static final LOG_TAG:Ljava/lang/String;

.field public static mSimEvtRegistered:[Z

.field private static mVsimServiceIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private mConRcvRegistered:Z

.field private mConnectivityReceiver:Landroid/content/BroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field private mMessenger:Landroid/os/Messenger;

.field private mModuleMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;",
            ">;"
        }
    .end annotation
.end field

.field private mServiceHandler:Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$ServiceHandler;

.field private mServiceLooper:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 51
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    .line 87
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    new-array v0, v0, [Z

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mSimEvtRegistered:[Z

    .line 102
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mVsimServiceIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mContext:Landroid/content/Context;

    .line 88
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConRcvRegistered:Z

    .line 90
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

    .line 93
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$1;-><init>(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConnectivityReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    .line 50
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->isDeviceReady()Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Z

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->onDeviceReady(Z)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->deactivateSimDevice(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updateE911Address(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->handleVoWifToggleOnEvent(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->handleVoWifToggleOffEvent(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->createDummyAccount(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->authorizeMsisdn(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->createValidTmoAccount(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->cancelMsisdnAuthorization(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;
    .param p2, "x2"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updateLineName(Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;
    .param p2, "x2"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updateDeviceName(Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;)V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->refreshSIT(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updateEntitlementUrl(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->activateAllLines(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->deactivateAllLines(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updateAccessSteering(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;
    .param p2, "x2"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getTrn(Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Messenger;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Messenger;
    .param p2, "x2"    # I

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->registerNsdsEventMessenger(Landroid/os/Messenger;I)V

    return-void
.end method

.method static synthetic access$2700(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Messenger;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Messenger;
    .param p2, "x2"    # I

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->unregisterNsdsEventMessenger(Landroid/os/Messenger;I)V

    return-void
.end method

.method static synthetic access$2800(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->retrieveAkaToken(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    .line 50
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->initNSDSMultiSimService()V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->onEventSimReady(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->activateSimDevice(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->activateLine(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->deactivateLine(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->openCreateAccountPage(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->openLoginPage(Landroid/os/Bundle;)V

    return-void
.end method

.method private activateAllLines(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 390
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 391
    .local v0, "imsi":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 392
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 393
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->activateAllVirtualLines()V

    .line 395
    :cond_0
    return-void
.end method

.method private activateLine(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "data"    # Landroid/os/Bundle;

    .line 615
    if-nez p1, :cond_0

    .line 616
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Bundle is empty for activate line. should have lineid, msisdn"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    return-void

    .line 619
    :cond_0
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 620
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "LINE_ID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 621
    .local v1, "lineId":J
    const-string v3, "MSISDN"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 622
    .local v3, "msisdn":Ljava/lang/String;
    const-string v4, "LINE_DETAIL"

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;

    .line 623
    .local v4, "lineDetail":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v5

    .line 624
    .local v5, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v5, :cond_1

    .line 625
    invoke-virtual {v5, v1, v2, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->activateLine(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/LineDetail;)V

    .line 627
    :cond_1
    return-void
.end method

.method private activateSimDevice(II)V
    .locals 3
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I

    .line 596
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "activateSimDevice: deviceEventType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 598
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 599
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->activateSimDevice(II)V

    .line 601
    :cond_0
    return-void
.end method

.method private activateSimDevice(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "data"    # Landroid/os/Bundle;

    .line 604
    const/4 v0, 0x0

    const-string v1, "SLOT"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 605
    .local v1, "slotid":I
    const-string v2, "EVENT_TYPE"

    const/16 v3, 0xb

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 607
    .local v2, "deviceEventType":I
    const-string v3, "RETRYCOUNT"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 608
    .local v0, "retryCount":I
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v3

    .line 609
    .local v3, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v3, :cond_0

    .line 610
    invoke-virtual {v3, v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->activateSimDevice(II)V

    .line 612
    :cond_0
    return-void
.end method

.method private addHuntGroupWithSmsCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "smsCode"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 482
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 483
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 484
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->addHuntGroupWithSmsCode(Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    :cond_0
    return-void
.end method

.method private authorizeMsisdn(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "data"    # Landroid/os/Bundle;

    .line 715
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 716
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "MSISDN"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 717
    .local v1, "msisdn":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v2

    .line 718
    .local v2, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v2, :cond_0

    .line 719
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->authorizeMsisdn(Ljava/lang/String;)V

    .line 721
    :cond_0
    return-void
.end method

.method private cancelMsisdnAuthorization(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "data"    # Landroid/os/Bundle;

    .line 706
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 707
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "MSISDN"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 708
    .local v1, "msisdn":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v2

    .line 709
    .local v2, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v2, :cond_0

    .line 710
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->cancelMsisdnAuthorization(Ljava/lang/String;)V

    .line 712
    :cond_0
    return-void
.end method

.method private confirmPushMsgDelivery(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;

    .line 461
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 462
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 463
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->confirmPushMsgDelivery(Ljava/lang/String;)V

    .line 465
    :cond_0
    return-void
.end method

.method private createDummyAccount(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "data"    # Landroid/os/Bundle;

    .line 697
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 698
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "MSISDN"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 699
    .local v1, "msisdn":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v2

    .line 700
    .local v2, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v2, :cond_0

    .line 701
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->createDummyAccount(Ljava/lang/String;)V

    .line 703
    :cond_0
    return-void
.end method

.method private createValidTmoAccount(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "data"    # Landroid/os/Bundle;

    .line 765
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;

    const-string v1, "TMOID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 766
    const-string v2, "TMOPW"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 767
    const-string v3, "MSISDN"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 768
    .local v0, "profile":Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 769
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 770
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->createValidTmoAccount(Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/ConsumerProfile;)V

    .line 772
    :cond_0
    return-void
.end method

.method private deactivateAllLines(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 398
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 399
    .local v0, "imsi":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 400
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 401
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->deactivateAllVirtualLines()V

    .line 403
    :cond_0
    return-void
.end method

.method private deactivateLine(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "data"    # Landroid/os/Bundle;

    .line 630
    if-nez p1, :cond_0

    .line 631
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Bundle is empty for de-activate line. should have lineid, msisdn"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    return-void

    .line 634
    :cond_0
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 635
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "LINE_ID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 636
    .local v1, "lineId":J
    const-string v3, "MSISDN"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 637
    .local v3, "msisdn":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v4

    .line 638
    .local v4, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v4, :cond_1

    .line 639
    invoke-virtual {v4, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->deactivateLine(JLjava/lang/String;)V

    .line 641
    :cond_1
    return-void
.end method

.method private deactivateSimDevice(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 684
    const-string v0, "force_due_to_auth_failure"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 685
    .local v0, "isForcedDueToAuthFailure":Z
    const-string v1, "IMSI"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 686
    .local v1, "imsi":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->deactivateSimDevice(ZLjava/lang/String;)V

    .line 687
    return-void
.end method

.method private deactivateSimDevice(ZLjava/lang/String;)V
    .locals 1
    .param p1, "forcedDuetoAuthFailure"    # Z
    .param p2, "imsi"    # Ljava/lang/String;

    .line 690
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 691
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 692
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->deactivateSimDevice(Z)V

    .line 694
    :cond_0
    return-void
.end method

.method private getGcmRegistrationToken(Ljava/lang/String;)V
    .locals 1
    .param p1, "imsi"    # Ljava/lang/String;

    .line 434
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 435
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getSimManager(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 436
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_0

    .line 437
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object p1

    .line 440
    .end local v0    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 441
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_1

    .line 442
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueGcmTokenRetrieval()V

    .line 444
    :cond_1
    return-void
.end method

.method private getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    .locals 5
    .param p1, "imsi"    # Ljava/lang/String;

    .line 532
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 533
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    return-object v0

    .line 535
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getSimManager(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 536
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 537
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    return-object v1

    .line 539
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Could not find any NSDSModule for imsi:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " returning for sim slot 0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    return-object v1
.end method

.method private getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    .locals 4
    .param p1, "simSlot"    # I

    .line 546
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    .line 547
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-nez v0, :cond_0

    .line 548
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "creating NSDSModule for simSlot:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleFactory;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleFactory;

    move-result-object v1

    .line 550
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getSimManager(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleFactory;->getNsdsModule(Lcom/sec/internal/ims/imsservice/SimManager;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 551
    if-eqz v0, :cond_0

    .line 552
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    :cond_0
    return-object v0
.end method

.method private getSimManager(I)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 1
    .param p1, "simSlot"    # I

    .line 559
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    return-object v0
.end method

.method private getSimManager(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 1
    .param p1, "imsi"    # Ljava/lang/String;

    .line 563
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManager(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    return-object v0
.end method

.method private getTrn(Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;)V
    .locals 4
    .param p1, "data"    # Landroid/os/Bundle;
    .param p2, "itrnReceivedListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;

    .line 746
    const-string v0, "imsi"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 747
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "FROM_MSISDN"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 748
    .local v1, "fromMsisdn":Ljava/lang/String;
    const-string v2, "TO_MSISDNS"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 749
    .local v2, "toMsisdns":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v3

    .line 750
    .local v3, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v3, :cond_0

    .line 751
    invoke-virtual {v3, v1, v2, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->getTRN(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/TRNReceivedListener;)V

    .line 753
    :cond_0
    return-void
.end method

.method private getVSimModuleForSimSlot2(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    .locals 2
    .param p1, "simSlot"    # I

    .line 591
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    .line 592
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    return-object v0
.end method

.method private handleVoWifToggleOffEvent(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 660
    const-string v0, "SLOT"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 661
    .local v0, "slotid":I
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 662
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 663
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->handleVoWifToggleOffEvent()V

    .line 665
    :cond_0
    return-void
.end method

.method private handleVoWifToggleOnEvent(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 652
    const-string v0, "SLOT"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 653
    .local v0, "slotid":I
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 654
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 655
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->handleVoWifToggleOnEvent()V

    .line 657
    :cond_0
    return-void
.end method

.method private initNSDSMultiSimService()V
    .locals 4

    .line 264
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initNSDSMultiSimService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mContext:Landroid/content/Context;

    .line 268
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mServiceLooper:Landroid/os/Looper;

    invoke-static {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->createInstance(Landroid/os/Looper;Landroid/content/Context;)Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    .line 269
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mServiceLooper:Landroid/os/Looper;

    invoke-static {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleFactory;->createInstance(Landroid/os/Looper;Landroid/content/Context;)V

    .line 272
    :try_start_0
    new-instance v0, Lcom/google/firebase/FirebaseOptions$Builder;

    invoke-direct {v0}, Lcom/google/firebase/FirebaseOptions$Builder;-><init>()V

    const-string v1, "1:907837128383:android:63ec13a18eb17af2"

    .line 273
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setApplicationId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object v0

    const-string v1, "AIzaSyC9rGRRr3J16mn510MIjZx0DbCEbwesCbM"

    .line 274
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setApiKey(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object v0

    const-string v1, "https://fir-e287d.firebaseio.com"

    .line 275
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setDatabaseUrl(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object v0

    const-string v1, "907837128383"

    .line 276
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setGcmSenderId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object v0

    const-string v1, "fir-e287d"

    .line 277
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setProjectId(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object v0

    const-string v1, "fir-e287d.appspot.com"

    .line 278
    invoke-virtual {v0, v1}, Lcom/google/firebase/FirebaseOptions$Builder;->setStorageBucket(Ljava/lang/String;)Lcom/google/firebase/FirebaseOptions$Builder;

    move-result-object v0

    .line 279
    invoke-virtual {v0}, Lcom/google/firebase/FirebaseOptions$Builder;->build()Lcom/google/firebase/FirebaseOptions;

    move-result-object v0

    .line 281
    .local v0, "options":Lcom/google/firebase/FirebaseOptions;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/google/firebase/FirebaseApp;->initializeApp(Landroid/content/Context;Lcom/google/firebase/FirebaseOptions;)Lcom/google/firebase/FirebaseApp;

    move-result-object v1

    if-nez v1, :cond_0

    .line 282
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "FirebaseApp initialization unsuccessful"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 284
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "FirebaseApp initialization successful"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    const/high16 v1, 0x14070000

    const-string v2, "FIS"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 289
    .end local v0    # "options":Lcom/google/firebase/FirebaseOptions;
    :goto_0
    goto :goto_1

    .line 287
    :catch_0
    move-exception v0

    .line 288
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FirebaseApp initialization unsuccessful: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private isConnected()Z
    .locals 6

    .line 825
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 826
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 828
    .local v1, "activeNetwork":Landroid/net/NetworkInfo;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 830
    .local v2, "isConnected":Z
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isConnected: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 832
    return v2
.end method

.method private isDeviceReady()Z
    .locals 3

    .line 806
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->isUserUnlocked(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 807
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isDeviceReady() User lock "

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 808
    return v1

    .line 811
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->checkMigrateDB(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 812
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->migrateDBToCe(Landroid/content/Context;)V

    .line 815
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->isConnected()Z

    move-result v0

    if-nez v0, :cond_2

    .line 816
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->registerConnectivityReceiver()V

    .line 817
    return v1

    .line 820
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->unregisterConnectivityReceiver()V

    .line 821
    const/4 v0, 0x1

    return v0
.end method

.method private onDeviceReady(Z)V
    .locals 2
    .param p1, "bootup"    # Z

    .line 852
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeviceReady()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    .line 854
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz p1, :cond_0

    .line 855
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->initForDeviceReady()V

    .line 857
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->onDeviceReady()V

    .line 858
    .end local v1    # "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    goto :goto_0

    .line 859
    :cond_1
    return-void
.end method

.method private onEventSimReady(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 775
    const/4 v0, 0x0

    const-string v1, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 776
    .local v1, "phoneId":I
    const-string v2, "com.sec.vsim.ericssonnsds.SIM_ABSENT"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 777
    .local v2, "absent":Z
    const-string v3, "com.sec.vsim.ericssonnsds.SIM_SWAPPED"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 779
    .local v0, "isSwapped":Z
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onEventSimReady: isSimAbsent "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 780
    if-eqz v2, :cond_0

    .line 781
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->onSimStateNotAvailable(I)V

    .line 782
    return-void

    .line 784
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "For sim slot :"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " isSimSwapped:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 788
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v3

    .line 789
    .local v3, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v3, :cond_1

    .line 790
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->onSimReady(Z)V

    .line 791
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->isDeviceReady()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 792
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->onDeviceReady()V

    .line 795
    :cond_1
    return-void
.end method

.method private onSimStateNotAvailable(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 865
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSimStateNotAvailable()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getVSimModuleForSimSlot2(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 867
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 868
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->onSimNotAvailable()V

    goto :goto_0

    .line 870
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onSimStateNotAvailable() - nsdsModule is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    :goto_0
    return-void
.end method

.method private openCreateAccountPage(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 668
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 669
    .local v0, "imsi":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 670
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 671
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->openCreateAccountPage()V

    .line 673
    :cond_0
    return-void
.end method

.method private openLoginPage(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 676
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 677
    .local v0, "imsi":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 678
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 679
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->openLoginPage()V

    .line 681
    :cond_0
    return-void
.end method

.method private performAccountLogin(Ljava/lang/String;)V
    .locals 1
    .param p1, "imsi"    # Ljava/lang/String;

    .line 468
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 469
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 470
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueAccountLogin()V

    .line 472
    :cond_0
    return-void
.end method

.method private performAccountLogout(IZLjava/lang/String;)V
    .locals 1
    .param p1, "reasonCode"    # I
    .param p2, "forcedDueToAuthFailure"    # Z
    .param p3, "imsi"    # Ljava/lang/String;

    .line 475
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 476
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 477
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueAccountLogout(IZ)V

    .line 479
    :cond_0
    return-void
.end method

.method private refreshDeviceInfo(IILjava/lang/String;)V
    .locals 4
    .param p1, "deviceEventType"    # I
    .param p2, "retryCount"    # I
    .param p3, "imsi"    # Ljava/lang/String;

    .line 489
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 490
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 491
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 492
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueRefreshDeviceAndServiceInfo(II)V

    .line 494
    .end local v0    # "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    :cond_0
    goto :goto_1

    .line 495
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Refresh all devices info"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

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

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    .line 497
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueRefreshDeviceAndServiceInfo(II)V

    .line 498
    .end local v1    # "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    goto :goto_0

    .line 500
    :cond_2
    :goto_1
    return-void
.end method

.method private refreshSIT(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "data"    # Landroid/os/Bundle;

    .line 756
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 757
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "MSISDN"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 758
    .local v1, "msisdn":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v2

    .line 759
    .local v2, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v2, :cond_0

    .line 760
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->requestNewSITFromEntitlement(Ljava/lang/String;)V

    .line 762
    :cond_0
    return-void
.end method

.method private registerConnectivityReceiver()V
    .locals 2

    .line 836
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConRcvRegistered:Z

    if-nez v0, :cond_0

    .line 837
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 838
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 839
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConnectivityReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 840
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConRcvRegistered:Z

    .line 842
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method private registerForSimEvents(I)V
    .locals 2
    .param p1, "simSlot"    # I

    .line 293
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->registerSimEventMessenger(Landroid/os/Messenger;I)V

    .line 294
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mSimEvtRegistered:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 295
    return-void
.end method

.method private registerNsdsEventMessenger(Landroid/os/Messenger;I)V
    .locals 1
    .param p1, "messenger"    # Landroid/os/Messenger;
    .param p2, "slotid"    # I

    .line 567
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 568
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 569
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->registerEventMessenger(Landroid/os/Messenger;)V

    .line 571
    :cond_0
    return-void
.end method

.method private removeLineSubscription(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;

    .line 454
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 455
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 456
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueRemoveLineSubscription(Ljava/lang/String;)V

    .line 458
    :cond_0
    return-void
.end method

.method private retrieveAkaToken(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "data"    # Landroid/os/Bundle;

    .line 581
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 582
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "EVENT_TYPE"

    const/16 v2, 0x13

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 583
    .local v1, "deviceEventType":I
    const-string v2, "RETRYCOUNT"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 584
    .local v2, "retryCount":I
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v3

    .line 585
    .local v3, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v3, :cond_0

    .line 586
    invoke-virtual {v3, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->retrieveAkaToken(II)V

    .line 588
    :cond_0
    return-void
.end method

.method public static startNsdsMultiSimService(Landroid/content/Context;I)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 884
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startNsdsMultiSimService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 886
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.vsim.ericssonnsds.START_NSDS_MULTISIM_SERVICE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 887
    const-string v1, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 888
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 889
    return-void
.end method

.method public static startVsimService(Landroid/content/Context;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 892
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startVsimService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 893
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mVsimServiceIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 894
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 895
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.vsimservice"

    const-string v2, "com.sec.internal.vsim.ericssonnsds.NSDSService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 896
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 897
    return-void
.end method

.method public static stopVsimService(Landroid/content/Context;)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .line 900
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mVsimServiceIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 901
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopVsimService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mVsimServiceIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 903
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 904
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.vsimservice"

    const-string v2, "com.sec.internal.vsim.ericssonnsds.NSDSService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 905
    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 907
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method private unregisterConnectivityReceiver()V
    .locals 1

    .line 845
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConRcvRegistered:Z

    if-eqz v0, :cond_0

    .line 846
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConnectivityReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 847
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mConRcvRegistered:Z

    .line 849
    :cond_0
    return-void
.end method

.method private unregisterNsdsEventMessenger(Landroid/os/Messenger;I)V
    .locals 1
    .param p1, "messenger"    # Landroid/os/Messenger;
    .param p2, "slotid"    # I

    .line 574
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 575
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 576
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->unregisterEventMessenger(Landroid/os/Messenger;)V

    .line 578
    :cond_0
    return-void
.end method

.method private updateAccessSteering(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 406
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 407
    .local v0, "imsi":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 408
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 409
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueAccessSteeringUpdate()V

    .line 411
    :cond_0
    return-void
.end method

.method private updateDeviceName(Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;)V
    .locals 5
    .param p1, "data"    # Landroid/os/Bundle;
    .param p2, "deviceNameUpdateListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;

    .line 735
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 736
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "DEVICE_ROW_ID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 737
    .local v1, "deviceRowId":J
    const-string v3, "DEVICE_NAME"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 738
    .local v3, "deviceNameName":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v4

    .line 739
    .local v4, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v4, :cond_0

    .line 740
    invoke-virtual {v4, v1, v2, v3, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->updateDeviceNameInEntitlement(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/DeviceNameUpdateListener;)V

    .line 743
    :cond_0
    return-void
.end method

.method private updateDeviceNameInDb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "deviceUId"    # Ljava/lang/String;
    .param p2, "deviceName"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 503
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 504
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 505
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->updateDeviceNameInDb(Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    :cond_0
    return-void
.end method

.method private updateE911Address(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .line 644
    const-string v0, "SLOT"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 645
    .local v0, "slotid":I
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForSimSlot(I)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v1

    .line 646
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v1, :cond_0

    .line 647
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->updateE911Address()V

    .line 649
    :cond_0
    return-void
.end method

.method private updateEntitlementUrl(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "data"    # Landroid/os/Bundle;

    .line 381
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 382
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "URL"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 383
    .local v1, "url":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v2

    .line 384
    .local v2, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v2, :cond_0

    .line 385
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->updateEntitlementUrl(Ljava/lang/String;)V

    .line 387
    :cond_0
    return-void
.end method

.method private updateLineName(Landroid/os/Bundle;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;)V
    .locals 5
    .param p1, "data"    # Landroid/os/Bundle;
    .param p2, "lineNameUpdateListener"    # Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;

    .line 724
    const-string v0, "IMSI"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 725
    .local v0, "imsi":Ljava/lang/String;
    const-string v1, "LINE_ID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 726
    .local v1, "lineId":J
    const-string v3, "LINE_NAME"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 727
    .local v3, "lineName":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v4

    .line 728
    .local v4, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v4, :cond_0

    .line 729
    invoke-virtual {v4, v1, v2, v3, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->updateLineNameInEntitlement(JLjava/lang/String;Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/listener/LineNameUpdateListener;)V

    .line 732
    :cond_0
    return-void
.end method

.method private updateLineNameInDb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "friendlyName"    # Ljava/lang/String;
    .param p3, "imsi"    # Ljava/lang/String;

    .line 511
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 512
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 513
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->updateLineNameInDb(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    :cond_0
    return-void
.end method

.method private updatePendingLineStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "transactionId"    # Ljava/lang/String;
    .param p2, "granteeMsisdn"    # Ljava/lang/String;
    .param p3, "grantStatus"    # Ljava/lang/String;
    .param p4, "imsi"    # Ljava/lang/String;

    .line 519
    invoke-direct {p0, p4}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 520
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 521
    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->updatePendingLineStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    :cond_0
    return-void
.end method

.method private updatePushTokenInEntitlment(Ljava/lang/String;)V
    .locals 1
    .param p1, "imsi"    # Ljava/lang/String;

    .line 447
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 448
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 449
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queuePushTokenUpdateInEntitlementServer()V

    .line 451
    :cond_0
    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 2
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 876
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->prepareDump(Ljava/io/PrintWriter;)V

    .line 877
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    .line 878
    .local v1, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->dump()V

    .line 879
    .end local v1    # "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    goto :goto_0

    .line 880
    :cond_0
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->postDump(Ljava/io/PrintWriter;)V

    .line 881
    return-void
.end method

.method public handleIntent(Landroid/content/Intent;II)V
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 298
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received startId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " flags:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " intent:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    if-eqz p1, :cond_11

    .line 303
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 309
    .local v0, "action":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onStartCommand: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    const-string v1, "imsi"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 312
    .local v1, "imsi":Ljava/lang/String;
    const-string v2, "com.samsung.nsds.action.ACTION_REQUEST_LOGIN_PAGE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 313
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->performAccountLogin(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 314
    :cond_0
    const-string v2, "com.samsung.nsds.action.ACTION_REQUEST_LOGOUT"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "force_due_to_auth_failure"

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 315
    const/4 v2, -0x1

    const-string v5, "logout_reason_code"

    invoke-virtual {p1, v5, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 316
    .local v2, "reasonCode":I
    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    .line 318
    .local v3, "forcedDueToAuthFailure":Z
    invoke-direct {p0, v2, v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->performAccountLogout(IZLjava/lang/String;)V

    .line 320
    .end local v2    # "reasonCode":I
    .end local v3    # "forcedDueToAuthFailure":Z
    goto/16 :goto_0

    :cond_1
    const-string v2, "com.samsung.nsds.action.ACTION_SIM_DEVICE_DEACTIVATION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 321
    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    .line 323
    .local v2, "forcedDueToAuthFailure":Z
    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->deactivateSimDevice(ZLjava/lang/String;)V

    .line 324
    .end local v2    # "forcedDueToAuthFailure":Z
    goto/16 :goto_0

    :cond_2
    const-string v2, "addHuntGroup"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "msisdn"

    if-eqz v2, :cond_4

    .line 325
    const-string/jumbo v2, "sms_code"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 326
    .local v2, "smsCode":Ljava/lang/String;
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 327
    .local v3, "msisdn":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 328
    invoke-direct {p0, v3, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->addHuntGroupWithSmsCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    .end local v2    # "smsCode":Ljava/lang/String;
    .end local v3    # "msisdn":Ljava/lang/String;
    :cond_3
    goto/16 :goto_0

    :cond_4
    const-string v2, "com.samsung.nsds.action.REFRESH_DEVICE_INFO"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 331
    const/16 v2, 0xd

    const-string v3, "device_event_type"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 333
    .local v2, "deviceEventType":I
    invoke-direct {p0, v2, v4, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->refreshDeviceInfo(IILjava/lang/String;)V

    .line 335
    .end local v2    # "deviceEventType":I
    goto/16 :goto_0

    :cond_5
    const-string v2, "com.samsung.nsds.action.UPDATE_DEVICE_NAME_IN_DB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 336
    const-string v2, "device_id"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 337
    .local v2, "deviceId":Ljava/lang/String;
    const-string v3, "device_name"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 338
    .local v3, "deviceName":Ljava/lang/String;
    invoke-direct {p0, v2, v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updateDeviceNameInDb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    .end local v2    # "deviceId":Ljava/lang/String;
    .end local v3    # "deviceName":Ljava/lang/String;
    goto/16 :goto_0

    :cond_6
    const-string v2, "com.samsung.nsds.action.UPDATE_PENDING_LINE_STATUS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 341
    const-string/jumbo v2, "transaction_id"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 342
    .local v2, "transactionId":Ljava/lang/String;
    const-string v3, "grantee_msisdn"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 343
    .local v3, "granteeMsisdn":Ljava/lang/String;
    const-string v4, "grant_status"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 344
    .local v4, "grantorStatus":Ljava/lang/String;
    invoke-direct {p0, v2, v3, v4, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updatePendingLineStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    .end local v2    # "transactionId":Ljava/lang/String;
    .end local v3    # "granteeMsisdn":Ljava/lang/String;
    .end local v4    # "grantorStatus":Ljava/lang/String;
    goto/16 :goto_0

    :cond_7
    const-string v2, "com.samsung.nsds.action.REFRESH_DEVICE_CONFIG"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 347
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->refreshDeviceConfig(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 349
    :cond_8
    const-string v2, "com.samsung.nsds.action.ACTION_SIM_DEVICE_ACTIVATION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 350
    const/16 v2, 0xb

    invoke-direct {p0, v2, v4}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->activateSimDevice(II)V

    goto :goto_0

    .line 352
    :cond_9
    const-string v2, "com.samsung.nsds.action.ACTION_UPDATE_PUSH_TOKEN_IN_SES"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 353
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updatePushTokenInEntitlment(Ljava/lang/String;)V

    goto :goto_0

    .line 355
    :cond_a
    const-string v2, "com.samsung.nsds.action.UPDATE_LINE_NAME_IN_DB"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 356
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 357
    .local v2, "deviceId":Ljava/lang/String;
    const-string v3, "line_label"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 358
    .local v3, "deviceName":Ljava/lang/String;
    invoke-direct {p0, v2, v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->updateLineNameInDb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    .end local v2    # "deviceId":Ljava/lang/String;
    .end local v3    # "deviceName":Ljava/lang/String;
    goto :goto_0

    :cond_b
    const-string v2, "com.samsung.nsds.action.ACTION_CONFIRM_PUSH_MSG_DELIVERY"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 361
    const/4 v2, 0x0

    .line 362
    .local v2, "slotid":I
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getSimManager(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 363
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v3, :cond_c

    .line 364
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    .line 367
    :cond_c
    invoke-static {v2}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkJanskyPhase2Enabled(I)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 368
    const-string v4, "confirmation_url"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 369
    .local v4, "confirmationUrl":Ljava/lang/String;
    invoke-direct {p0, v4, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->confirmPushMsgDelivery(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    .end local v2    # "slotid":I
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v4    # "confirmationUrl":Ljava/lang/String;
    :cond_d
    goto :goto_0

    :cond_e
    const-string v2, "com.samsung.nsds.action.ACTION_REFRESH_GCM_TOKEN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 372
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getGcmRegistrationToken(Ljava/lang/String;)V

    goto :goto_0

    .line 374
    :cond_f
    const-string v2, "com.sec.vsim.ericssonnsds.ACTION_REMOVE_LINE_SUBSCRIPTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 375
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 376
    .local v2, "msisdn":Ljava/lang/String;
    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->removeLineSubscription(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    .end local v2    # "msisdn":Ljava/lang/String;
    :cond_10
    :goto_0
    return-void

    .line 305
    .end local v0    # "action":Ljava/lang/String;
    .end local v1    # "imsi":Ljava/lang/String;
    :cond_11
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "handleIntent() - Intent is null. return...."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 231
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onBind"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public onCreate()V
    .locals 4

    .line 201
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 204
    :try_start_0
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$UserHandle;->myUserId()I

    move-result v0

    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 205
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Do not initialize on background user"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 206
    return-void

    .line 210
    :cond_0
    goto :goto_0

    .line 208
    :catch_0
    move-exception v0

    .line 209
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "IllegalStateException occurred"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    new-instance v0, Landroid/os/HandlerThread;

    const/16 v1, 0xa

    const-string v2, "NSDSMultiSimService"

    invoke-direct {v0, v2, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 215
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 216
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mServiceLooper:Landroid/os/Looper;

    .line 217
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$ServiceHandler;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mServiceLooper:Landroid/os/Looper;

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$ServiceHandler;-><init>(Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$ServiceHandler;

    .line 218
    new-instance v1, Landroid/os/Messenger;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService$ServiceHandler;

    invoke-direct {v1, v2}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mMessenger:Landroid/os/Messenger;

    .line 221
    :try_start_1
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    .line 222
    .local v1, "msg":Landroid/os/Message;
    const/16 v2, 0xc7

    iput v2, v1, Landroid/os/Message;->what:I

    .line 223
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v2, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 226
    .end local v1    # "msg":Landroid/os/Message;
    goto :goto_1

    .line 224
    :catch_1
    move-exception v1

    .line 225
    .local v1, "re":Landroid/os/RemoteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v3, "initialize failed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    .end local v1    # "re":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 237
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mMessenger:Landroid/os/Messenger;

    if-eqz v0, :cond_0

    .line 239
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->unregisterSimEventMessenger(Landroid/os/Messenger;)V

    .line 241
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 242
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 246
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onStartCommand"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 248
    const/4 v1, 0x0

    const-string v2, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 249
    .local v1, "slotIndex":I
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mSimEvtRegistered:[Z

    aget-boolean v2, v2, v1

    if-nez v2, :cond_0

    .line 250
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->registerForSimEvents(I)V

    .line 252
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Received <"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "> startId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " intent:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->handleIntent(Landroid/content/Intent;II)V

    .line 255
    .end local v1    # "slotIndex":I
    nop

    .line 260
    return v0

    .line 256
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIntent() - Intent is null. return...."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    return v0
.end method

.method public refreshDeviceConfig(Ljava/lang/String;)V
    .locals 3
    .param p1, "imsi"    # Ljava/lang/String;

    .line 419
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 420
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->getNsdsModuleForImsi(Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    move-result-object v0

    .line 421
    .local v0, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    if-eqz v0, :cond_0

    .line 422
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueRefreshDeviceConfig(I)V

    .line 424
    .end local v0    # "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    :cond_0
    goto :goto_1

    .line 425
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Refresh device config for all modules"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->mModuleMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;

    .line 427
    .local v2, "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;->queueRefreshDeviceConfig(I)V

    .line 428
    .end local v2    # "nsdsModule":Lcom/sec/internal/ims/entitlement/nsds/NSDSModuleBase;
    goto :goto_0

    .line 430
    :cond_2
    :goto_1
    return-void
.end method
