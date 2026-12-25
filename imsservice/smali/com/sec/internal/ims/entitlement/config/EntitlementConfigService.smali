.class public Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;
.super Landroid/app/Service;
.source "EntitlementConfigService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;
    }
.end annotation


# static fields
.field public static final ACTION_REFRESH_DEVICE_CONFIG:Ljava/lang/String; = "com.sec.vsim.ericssonnsds.REFRESH_DEVICE_CONFIG"

.field public static final ACTION_RETRY_DEVICE_CONFIG:Ljava/lang/String; = "com.sec.vsim.ericssonnsds.RETRY_DEVICE_CONFIG"

.field public static final ACTION_START_CONFIG_SERVICE:Ljava/lang/String; = "com.sec.vsim.ericssonnsds.START_CONFIG_SERVICE"

.field public static final EVENT_AKA_TOKEN_RETRIEVAL:I = 0xc8

.field public static final EVENT_FORCE_CONFIG_UPDATE:I = 0x6c

.field public static final EVENT_INITIALIZE:I = 0x6a

.field public static final EVENT_REFRESH_DEVICE_CONFIG:I = 0x6b

.field public static final EVENT_UPDATE_ENTITLEMENT_URL:I = 0xc9

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mConRcvRegistered:Z

.field private mConfigReceiver:Landroid/content/BroadcastReceiver;

.field private mConnectivityReceiver:Landroid/content/BroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mMessenger:Landroid/os/Messenger;

.field private mModuleMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;",
            ">;"
        }
    .end annotation
.end field

.field private mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

.field private mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

.field private mServiceLooper:Landroid/os/Looper;

.field private mSimEvtRegistered:[Z

.field private mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    const-class v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 56
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    .line 60
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 63
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConRcvRegistered:Z

    .line 65
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v1

    new-array v1, v1, [Z

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mSimEvtRegistered:[Z

    .line 67
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mModuleMap:Ljava/util/Map;

    .line 70
    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 72
    new-instance v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$1;-><init>(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConnectivityReceiver:Landroid/content/BroadcastReceiver;

    .line 81
    new-instance v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$2;-><init>(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConfigReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    .line 44
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->isDeviceReady()Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    .line 44
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->onDeviceReady()V

    return-void
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 44
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->updateEntitlementUrl(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 44
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)Lcom/sec/internal/ims/util/SimpleEventLog;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    .line 44
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    .line 44
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    .line 44
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->initEntitlementConfigService()V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;
    .param p1, "x1"    # Landroid/os/Bundle;

    .line 44
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->onEventSimReady(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;
    .param p1, "x1"    # I

    .line 44
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->onDeviceReady(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;
    .param p1, "x1"    # I

    .line 44
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->forceConfigUpdate(I)V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;
    .param p1, "x1"    # I

    .line 44
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->retriveAkaToken(I)V

    return-void
.end method

.method private addAndGetConfigModule(I)Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    .locals 4
    .param p1, "phoneId"    # I

    .line 331
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;

    .line 332
    .local v0, "configModule":Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    if-nez v0, :cond_0

    .line 333
    invoke-static {}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigFactory;->getInstance()Lcom/sec/internal/ims/entitlement/config/EntitlementConfigFactory;

    move-result-object v1

    .line 334
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->getSimManager(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigFactory;->getDeviceConfigModule(Lcom/sec/internal/ims/imsservice/SimManager;)Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;

    move-result-object v0

    .line 335
    if-eqz v0, :cond_0

    .line 336
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addAndGetConfigModule: added for phoneId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    :cond_0
    return-object v0
.end method

.method private forceConfigUpdate(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 370
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;

    .line 371
    .local v0, "configModule":Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    if-nez v0, :cond_0

    .line 372
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "configModule is null for slotid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    return-void

    .line 376
    :cond_0
    instance-of v1, v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;

    if-eqz v1, :cond_1

    .line 377
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;->forceConfigUpdate()V

    goto :goto_0

    .line 379
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "check why config module is not instance of NSDSConfigModule"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    :goto_0
    return-void
.end method

.method private getSimManager(I)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 1
    .param p1, "simSlot"    # I

    .line 344
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    return-object v0
.end method

.method private initEntitlementConfigService()V
    .locals 4

    .line 221
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initEntitlementConfigService: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    .line 224
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const/16 v3, 0x14

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 226
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    .line 227
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->registerConfigReceiver()V

    .line 229
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceLooper:Landroid/os/Looper;

    invoke-static {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->createInstance(Landroid/os/Looper;Landroid/content/Context;)Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    .line 230
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceLooper:Landroid/os/Looper;

    invoke-static {v0, p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigFactory;->createInstance(Landroid/os/Looper;Landroid/content/Context;)V

    .line 231
    return-void
.end method

.method private isConnected()Z
    .locals 6

    .line 291
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 292
    .local v0, "cm":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 294
    .local v1, "activeNetwork":Landroid/net/NetworkInfo;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 296
    .local v2, "isConnected":Z
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isConnected: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    return v2
.end method

.method private isDeviceReady()Z
    .locals 3

    .line 272
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->isUserUnlocked(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 273
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isDeviceReady() User lock "

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    return v1

    .line 277
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->checkMigrateDB(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 278
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->migrateDBToCe(Landroid/content/Context;)V

    .line 281
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->isConnected()Z

    move-result v0

    if-nez v0, :cond_2

    .line 282
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->registerConnectivityReceiver()V

    .line 283
    return v1

    .line 286
    :cond_2
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->unregisterConnectivityReceiver()V

    .line 287
    const/4 v0, 0x1

    return v0
.end method

.method private onDeviceReady()V
    .locals 2

    .line 356
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDeviceReady"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mModuleMap:Ljava/util/Map;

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

    check-cast v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;

    .line 358
    .local v1, "configModule":Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;->onDeviceReady()V

    .line 359
    .end local v1    # "configModule":Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    goto :goto_0

    .line 360
    :cond_0
    return-void
.end method

.method private onDeviceReady(I)V
    .locals 3
    .param p1, "simslot"    # I

    .line 348
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDeviceReady for simSlot : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;

    .line 350
    .local v0, "configModule":Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    if-eqz v0, :cond_0

    .line 351
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;->onDeviceReady()V

    .line 353
    :cond_0
    return-void
.end method

.method private onEventSimReady(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "bundle"    # Landroid/os/Bundle;

    .line 239
    const/4 v0, 0x0

    const-string v1, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 240
    .local v1, "phoneId":I
    const-string v2, "com.sec.vsim.ericssonnsds.SIM_ABSENT"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 241
    .local v2, "absent":Z
    const-string v3, "com.sec.vsim.ericssonnsds.SIM_SWAPPED"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 243
    .local v0, "isSwapped":Z
    sget-object v3, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onEventSimReady: isSimAbsent "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    if-eqz v2, :cond_0

    .line 245
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->onSimStateNotAvailable()V

    .line 246
    return-void

    .line 248
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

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

    .line 250
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->addAndGetConfigModule(I)Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;

    move-result-object v3

    .line 251
    .local v3, "configModule":Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/MnoNsdsConfigStrategyCreator;->updateMnoStrategy(Landroid/content/Context;I)V

    .line 253
    if-eqz v3, :cond_1

    .line 254
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;->onSimReady(Z)V

    .line 255
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->isDeviceReady()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 256
    invoke-virtual {v3}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;->onDeviceReady()V

    goto :goto_0

    .line 259
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v5, "onEventSimReady: config module was not initiated"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    :cond_2
    :goto_0
    return-void
.end method

.method private onSimStateNotAvailable()V
    .locals 2

    .line 366
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSimStateNotAvailable()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    return-void
.end method

.method private registerConfigReceiver()V
    .locals 2

    .line 318
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 319
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.nsds.action.DEVICE_CONFIG_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 320
    const-string v1, "com.sec.vsim.ericssonnsds.REFRESH_DEVICE_CONFIG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 321
    const-string v1, "com.sec.vsim.ericssonnsds.RETRY_DEVICE_CONFIG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 322
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConfigReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 323
    return-void
.end method

.method private registerConnectivityReceiver()V
    .locals 2

    .line 302
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConRcvRegistered:Z

    if-nez v0, :cond_0

    .line 303
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 304
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 305
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConnectivityReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 306
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConRcvRegistered:Z

    .line 308
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_0
    return-void
.end method

.method private registerForSimEvents(I)V
    .locals 2
    .param p1, "simSlot"    # I

    .line 234
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->registerSimEventMessenger(Landroid/os/Messenger;I)V

    .line 235
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mSimEvtRegistered:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p1

    .line 236
    return-void
.end method

.method private retriveAkaToken(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 384
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mModuleMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;

    .line 385
    .local v0, "configModule":Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
    if-nez v0, :cond_0

    .line 386
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "configModule is null for slotid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    return-void

    .line 390
    :cond_0
    instance-of v1, v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;

    if-eqz v1, :cond_1

    .line 391
    invoke-virtual {v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;->retriveAkaToken()V

    goto :goto_0

    .line 393
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "check why config module is not instance of NSDSConfigModule"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    :goto_0
    return-void
.end method

.method public static startEntitlementConfigService(Landroid/content/Context;I)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 416
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startEntitlementConfigService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 418
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.vsim.ericssonnsds.START_CONFIG_SERVICE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 419
    const-string v1, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 420
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 421
    return-void
.end method

.method private unregisterConfigReceiver()V
    .locals 1

    .line 326
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConfigReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 327
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConfigReceiver:Landroid/content/BroadcastReceiver;

    .line 328
    return-void
.end method

.method private unregisterConnectivityReceiver()V
    .locals 1

    .line 311
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConRcvRegistered:Z

    if-eqz v0, :cond_0

    .line 312
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConnectivityReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 313
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mConRcvRegistered:Z

    .line 315
    :cond_0
    return-void
.end method

.method private updateEntitlementUrl(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "data"    # Landroid/os/Bundle;

    .line 398
    const-string v0, "URL"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 399
    .local v0, "url":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateEntitlementUrl: url "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 401
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "updateEntitlementUrl: empty or null url"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    return-void

    .line 405
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 407
    .local v1, "deviceid":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 409
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mNSDSDatabaseHelper:Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 410
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v4

    .line 409
    invoke-virtual {v2, v1, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSDatabaseHelper;->deleteConfigAndResetDeviceAndAccountStatus(Ljava/lang/String;Ljava/lang/String;I)V

    .line 412
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mContext:Landroid/content/Context;

    invoke-static {v2, v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->setEntitlementServerUrl(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 1
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 425
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->prepareDump(Ljava/io/PrintWriter;)V

    .line 426
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 427
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->postDump(Ljava/io/PrintWriter;)V

    .line 428
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .line 168
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onBind"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public onCreate()V
    .locals 4

    .line 148
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 149
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "EntitlementConfigService"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 152
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 153
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceLooper:Landroid/os/Looper;

    .line 154
    new-instance v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceLooper:Landroid/os/Looper;

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;-><init>(Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    .line 155
    new-instance v1, Landroid/os/Messenger;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    invoke-direct {v1, v2}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mMessenger:Landroid/os/Messenger;

    .line 158
    :try_start_0
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    .line 159
    .local v1, "msg":Landroid/os/Message;
    const/16 v2, 0x6a

    iput v2, v1, Landroid/os/Message;->what:I

    .line 160
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v2, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    .end local v1    # "msg":Landroid/os/Message;
    goto :goto_0

    .line 161
    :catch_0
    move-exception v1

    .line 162
    .local v1, "re":Landroid/os/RemoteException;
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v3, "initialize failed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    .end local v1    # "re":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 174
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mMessenger:Landroid/os/Messenger;

    if-eqz v0, :cond_0

    .line 176
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->unregisterSimEventMessenger(Landroid/os/Messenger;)V

    .line 178
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->unregisterConfigReceiver()V

    .line 179
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 180
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 7
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 184
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onStartCommand"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    const/4 v0, 0x1

    if-eqz p1, :cond_5

    .line 186
    const-string v1, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 187
    .local v3, "slotIndex":I
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mSimEvtRegistered:[Z

    aget-boolean v4, v4, v3

    if-nez v4, :cond_0

    .line 188
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->registerForSimEvents(I)V

    .line 190
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Received <"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "> startId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " intent:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.sec.vsim.ericssonnsds.REFRESH_DEVICE_CONFIG"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 193
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.sec.vsim.ericssonnsds.RETRY_DEVICE_CONFIG"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 194
    :cond_1
    const-string v4, "device_event_type"

    invoke-virtual {p1, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    .line 195
    .local v4, "eventType":I
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 197
    .local v1, "simSlotIdx":I
    const/16 v2, 0x12

    if-eq v4, v2, :cond_3

    const/16 v2, 0x13

    if-eq v4, v2, :cond_2

    .line 207
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    const/16 v5, 0x6b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 208
    .local v2, "msg":Landroid/os/Message;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 203
    .end local v2    # "msg":Landroid/os/Message;
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    const/16 v5, 0xc8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 204
    .restart local v2    # "msg":Landroid/os/Message;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 205
    goto :goto_0

    .line 199
    .end local v2    # "msg":Landroid/os/Message;
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    const/16 v5, 0x6c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 200
    .restart local v2    # "msg":Landroid/os/Message;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->mServiceHandler:Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;

    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService$ServiceHandler;->sendMessage(Landroid/os/Message;)Z

    .line 201
    nop

    .line 212
    .end local v1    # "simSlotIdx":I
    .end local v2    # "msg":Landroid/os/Message;
    .end local v3    # "slotIndex":I
    .end local v4    # "eventType":I
    :cond_4
    :goto_0
    nop

    .line 217
    return v0

    .line 213
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "handleIntent() - Intent is null. return...."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    return v0
.end method

.method public registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    .locals 2
    .param p1, "receiver"    # Landroid/content/BroadcastReceiver;
    .param p2, "filter"    # Landroid/content/IntentFilter;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    const/4 v0, 0x2

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method
