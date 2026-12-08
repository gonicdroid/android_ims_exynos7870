.class public Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;
.super Landroid/os/Handler;
.source "NSDSSimEventManager.java"


# static fields
.field private static final EVENT_SIMMOBILITY_CHANGED:I = 0x2

.field private static final EVENT_SIM_SUBSCRIBE_ID_CHANGED:I = 0x1

.field private static final EVT_SIM_READY:I = 0x0

.field private static final EVT_SIM_REFRESH:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String; = "NSDSSimEventManager"

.field public static final NOTIFY_SIM_READY:I = 0x64

.field private static mInstance:Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mContentObserver:Landroid/database/ContentObserver;

.field private final mContext:Landroid/content/Context;

.field private mDeviceReadyReceiver:Landroid/content/BroadcastReceiver;

.field private mSimEvtMessengers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/Messenger;",
            ">;"
        }
    .end annotation
.end field

.field private mSimEvtRegistered:Z

.field private mSimManagers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/SimManager;",
            ">;"
        }
    .end annotation
.end field

.field private mSimMobilitystatus:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 67
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mInstance:Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    .line 70
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->sUriMatcher:Landroid/content/UriMatcher;

    .line 73
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SIM_MOBILITY:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getAuthority()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SIM_MOBILITY:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 74
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 73
    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 75
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 111
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    .line 58
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtRegistered:Z

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimMobilitystatus:Ljava/util/Map;

    .line 77
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager$1;-><init>(Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mDeviceReadyReceiver:Landroid/content/BroadcastReceiver;

    .line 89
    new-instance v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager$2;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager$2;-><init>(Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContentObserver:Landroid/database/ContentObserver;

    .line 112
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    .line 113
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->initSimManagers()V

    .line 114
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->registerContentObserver()V

    .line 115
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->registerDeviceReadyReceiver()V

    .line 116
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    .line 50
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->isDeviceReady()Z

    move-result v0

    return v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    .line 50
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;
    .param p1, "x1"    # I

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->onEventSimReady(I)V

    return-void
.end method

.method static synthetic access$300()Landroid/content/UriMatcher;
    .locals 1

    .line 50
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->sUriMatcher:Landroid/content/UriMatcher;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;
    .param p1, "x1"    # I

    .line 50
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->onSimMobilityChanged(I)V

    return-void
.end method

.method public static createInstance(Landroid/os/Looper;Landroid/content/Context;)Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;
    .locals 2
    .param p0, "looper"    # Landroid/os/Looper;
    .param p1, "context"    # Landroid/content/Context;

    .line 123
    const-class v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    monitor-enter v0

    .line 124
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mInstance:Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    if-nez v1, :cond_0

    .line 125
    new-instance v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    invoke-direct {v1, p1, p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    sput-object v1, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mInstance:Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    .line 127
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mInstance:Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    return-object v0

    .line 127
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static getInstance()Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;
    .locals 1

    .line 119
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mInstance:Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;

    return-object v0
.end method

.method private getSimEvtBundle(Lcom/sec/internal/ims/imsservice/SimManager;)Landroid/os/Bundle;
    .locals 5
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 336
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 337
    .local v0, "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSimEvtBundle: phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NSDSSimEventManager"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    if-ltz v0, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 340
    .local v1, "noSim":Z
    :goto_1
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 341
    .local v2, "simEvtBundle":Landroid/os/Bundle;
    const-string v3, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 342
    const-string v3, "com.sec.vsim.ericssonnsds.SIM_ABSENT"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 343
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->isSimSwapPedning(I)Z

    move-result v3

    const-string v4, "com.sec.vsim.ericssonnsds.SIM_SWAPPED"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 345
    return-object v2
.end method

.method private initSimManagers()V
    .locals 5

    .line 215
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 216
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 218
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 219
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimMobilitystatus:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 222
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtRegistered:Z

    if-nez v0, :cond_1

    .line 223
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->registerForSimEvents()V

    .line 225
    :cond_1
    return-void
.end method

.method private isDeviceReady()Z
    .locals 2

    .line 465
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->isUserUnlocked(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 466
    const-string v0, "NSDSSimEventManager"

    const-string v1, "isDeviceReady() User lock "

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    const/4 v0, 0x0

    return v0

    .line 470
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->checkMigrateDB(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 471
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->migrateDBToCe(Landroid/content/Context;)V

    .line 474
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->unregisterDeviceReadyReceiver()V

    .line 475
    const/4 v0, 0x1

    return v0
.end method

.method private isSimSwapPedning(I)Z
    .locals 2
    .param p1, "simSlot"    # I

    .line 314
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 315
    .local v0, "deviceUid":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isSimSwapPending(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method private isSimSwapped(I)Z
    .locals 7
    .param p1, "simSlot"    # I

    .line 294
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 295
    .local v0, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    const-string v2, "imsi"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getPrefForSlot(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 297
    .local v1, "prevImsiForSlot":Ljava/lang/String;
    if-nez v0, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    .line 299
    .local v3, "currImsiForSlot":Ljava/lang/String;
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    const-string/jumbo v5, "prev_imsi"

    invoke-static {v4, p1, v5, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->savePrefForSlot(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 301
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v4, p1, v2, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->savePrefForSlot(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 304
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 305
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const-string/jumbo v6, "pending_sim_swap"

    invoke-static {v2, v4, v6, v5}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 307
    return v5

    .line 310
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->isSimSwapPedning(I)Z

    move-result v2

    return v2
.end method

.method private notifyLazySimReady(Landroid/os/Messenger;I)V
    .locals 4
    .param p1, "messenger"    # Landroid/os/Messenger;
    .param p2, "simSlot"    # I

    .line 281
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 282
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 284
    :try_start_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->obtainSimReadyMessage(Lcom/sec/internal/ims/imsservice/SimManager;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 285
    return-void

    .line 286
    :catch_0
    move-exception v1

    .line 287
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyLazySimReady: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NSDSSimEventManager"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 291
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_0
    return-void
.end method

.method private notifyMessengerSimReady(Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 5
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 319
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    monitor-enter v0

    .line 320
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_0

    .line 322
    :try_start_1
    const-string v2, "NSDSSimEventManager"

    const-string v3, "notifyMessengerSimReady: notified"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Messenger;

    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->obtainSimReadyMessage(Lcom/sec/internal/ims/imsservice/SimManager;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 330
    goto :goto_1

    .line 324
    :catch_0
    move-exception v2

    .line 328
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_2
    const-string v3, "NSDSSimEventManager"

    const-string v4, "notifyMessengerSimReady: dead messenger, removed"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 320
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 332
    .end local v1    # "i":I
    :cond_0
    monitor-exit v0

    .line 333
    return-void

    .line 332
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private notifySimReady(ZI)V
    .locals 5
    .param p1, "absent"    # Z
    .param p2, "phoneId"    # I

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifySimReady, isSimAbsent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NSDSSimEventManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 266
    .local v0, "deviceUid":Ljava/lang/String;
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->isSimSwapped(I)Z

    move-result v2

    .line 267
    .local v2, "isSimSwapped":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "For sim slot :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " isSimSwapped:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",SIMSWAP:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v3, 0x14010002

    invoke-static {v3, v1}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 270
    if-eqz v2, :cond_0

    .line 271
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->clearEntitlementServerUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 272
    invoke-static {}, Lcom/sec/internal/ims/entitlement/nsds/strategy/MnoNsdsStrategyCreator;->resetMnoStrategy()V

    .line 274
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/MnoNsdsConfigStrategyCreator;->updateMnoStrategy(Landroid/content/Context;I)V

    .line 276
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 277
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->notifyMessengerSimReady(Lcom/sec/internal/ims/imsservice/SimManager;)V

    .line 278
    return-void
.end method

.method private obtainSimReadyMessage(Lcom/sec/internal/ims/imsservice/SimManager;)Landroid/os/Message;
    .locals 2
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 349
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 350
    .local v0, "msg":Landroid/os/Message;
    const/16 v1, 0x64

    iput v1, v0, Landroid/os/Message;->what:I

    .line 351
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimEvtBundle(Lcom/sec/internal/ims/imsservice/SimManager;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 352
    return-object v0
.end method

.method private onEventSimReady(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NSDSSimEventManager["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onEventSimReady:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->isDeviceReady()Z

    move-result v0

    if-nez v0, :cond_0

    .line 230
    return-void

    .line 233
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 234
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_1

    .line 235
    return-void

    .line 237
    :cond_1
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz p1, :cond_3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasNoSim()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move v3, v1

    goto :goto_1

    :cond_3
    :goto_0
    move v3, v2

    .line 238
    .local v3, "noSim":Z
    :goto_1
    if-nez v3, :cond_4

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->hasVsim()Z

    move-result v4

    if-eqz v4, :cond_5

    :cond_4
    move v1, v2

    :cond_5
    invoke-direct {p0, v1, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->notifySimReady(ZI)V

    .line 239
    return-void
.end method

.method private onSimMobilityChanged(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 447
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 448
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const/4 v1, 0x0

    .line 449
    .local v1, "simmoiblity":Z
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getProfiles()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/settings/ImsProfile;

    .line 450
    .local v3, "p":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getSimMobility()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 451
    const/4 v1, 0x1

    .line 452
    goto :goto_1

    .line 454
    .end local v3    # "p":Lcom/sec/ims/settings/ImsProfile;
    :cond_0
    goto :goto_0

    .line 456
    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimMobilitystatus:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eq v1, v2, :cond_2

    .line 457
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onSimMobilityChanged to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " : Start again entitlement service"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NSDSSimEventManager"

    invoke-static {v3, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 459
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimMobilitystatus:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->startIMSDeviceConfigService(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)V

    .line 462
    :cond_2
    return-void
.end method

.method private onSimSubscribeIdChanged(Landroid/telephony/SubscriptionInfo;)V
    .locals 4
    .param p1, "subInfo"    # Landroid/telephony/SubscriptionInfo;

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSimSubscribeIdChanged, SimSlot: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", subId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 254
    const-string v1, "NSDSSimEventManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 257
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    invoke-virtual {p1}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 258
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/SimManager;->setSubscriptionInfo(Landroid/telephony/SubscriptionInfo;)V

    .line 260
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 261
    :cond_1
    return-void
.end method

.method private registerContentObserver()V
    .locals 4

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_SIM_MOBILITY:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 134
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContentObserver:Landroid/database/ContentObserver;

    .line 133
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 135
    return-void
.end method

.method private registerDeviceReadyReceiver()V
    .locals 3

    .line 182
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 183
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.internal.ims.entitlement.DEVICE_READY_AFTER_BOOTUP"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 184
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mDeviceReadyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 185
    return-void
.end method

.method private registerForSimEvents()V
    .locals 5

    .line 242
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 243
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "registerForSimEvents: phoneId "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "NSDSSimEventManager"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 245
    const/4 v3, 0x3

    invoke-virtual {v1, p0, v3, v2}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRefresh(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 246
    invoke-virtual {v1, p0, v3, v2}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRemoved(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 247
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 248
    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0, v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->registerForSubIdChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 250
    iput-boolean v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtRegistered:Z

    .line 251
    return-void
.end method

.method public static startIMSDeviceConfigService(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)V
    .locals 12
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "sm"    # Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 356
    const/4 v0, 0x0

    .line 357
    .local v0, "startConfigService":Z
    const/4 v1, 0x0

    .line 359
    .local v1, "startNsdsService":Z
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 360
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimSlotIndex()I

    move-result v3

    .line 361
    .local v3, "phoneId":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startIMSDeviceConfigService : check CSC , Mnoname: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMnoName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 361
    const-string v5, "NSDSSimEventManager"

    invoke-static {v5, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 363
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",START:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMnoName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x14010000

    invoke-static {v6, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 366
    const-string v4, "Nsds"

    invoke-static {p0, v4, v3}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_1

    .line 367
    const-string v4, "Jansky"

    invoke-static {p0, v4, v3}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v4

    if-nez v4, :cond_1

    .line 368
    const-string v4, "JanskyPhase2"

    invoke-static {p0, v4, v3}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 371
    :cond_0
    const-string v4, "Nsdsconfig"

    invoke-static {p0, v4, v3}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 372
    const/4 v0, 0x1

    goto :goto_1

    .line 369
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 370
    const/4 v1, 0x1

    .line 375
    :cond_2
    :goto_1
    if-nez v0, :cond_3

    if-eqz v1, :cond_9

    .line 376
    :cond_3
    invoke-static {p0, v3}, Lcom/sec/internal/ims/entitlement/util/NSDSConfigHelper;->getConfigServer(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    .line 377
    .local v4, "configserver":Ljava/lang/String;
    const-string v6, ""

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 378
    const/4 v0, 0x0

    .line 379
    const/4 v1, 0x0

    .line 380
    const-string/jumbo v6, "startIMSDeviceConfigService : Not support ES server"

    invoke-static {v5, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 383
    :cond_4
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityActivated(I)Z

    move-result v6

    if-nez v6, :cond_9

    .line 384
    invoke-static {p0, p1}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v6

    .line 385
    .local v6, "cscImsSettings":Landroid/content/ContentValues;
    const/4 v7, 0x0

    .line 386
    .local v7, "isEnableVoLTE":Z
    const/4 v8, 0x0

    .line 387
    .local v8, "isEnableVoWIFI":Z
    const/4 v9, 0x0

    .line 388
    .local v9, "isEnableRCSChat":Z
    if-eqz v6, :cond_8

    .line 389
    const/4 v10, 0x0

    const-string v11, "EnableVoLTE"

    invoke-static {v6, v11, v10}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v7

    .line 391
    const-string v11, "EnableVoiceoverWIFI"

    invoke-static {v6, v11, v10}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v8

    .line 393
    const-string v11, "EnableRCSchat"

    invoke-static {v6, v11, v10}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v9

    .line 395
    if-nez v7, :cond_7

    if-nez v8, :cond_7

    .line 396
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v10, :cond_5

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v10, :cond_5

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK_LAB:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v10, :cond_6

    .line 397
    :cond_5
    const/4 v1, 0x0

    .line 398
    const/4 v0, 0x0

    .line 400
    :cond_6
    const-string/jumbo v10, "startIMSDeviceConfigService : Nsds is disabled"

    invoke-static {v5, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    :cond_7
    if-nez v9, :cond_9

    .line 404
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v10, :cond_9

    .line 405
    const/4 v1, 0x0

    .line 406
    const/4 v0, 0x0

    .line 407
    const-string/jumbo v10, "startIMSDeviceConfigService : ConfigService is disabled"

    invoke-static {v5, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 411
    :cond_8
    const-string/jumbo v10, "startIMSDeviceConfigService : No ImsSettings"

    invoke-static {v5, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    const/4 v1, 0x0

    .line 413
    const/4 v0, 0x0

    .line 418
    .end local v4    # "configserver":Ljava/lang/String;
    .end local v6    # "cscImsSettings":Landroid/content/ContentValues;
    .end local v7    # "isEnableVoLTE":Z
    .end local v8    # "isEnableVoWIFI":Z
    .end local v9    # "isEnableRCSChat":Z
    :cond_9
    :goto_2
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->GCI:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_a

    .line 419
    const-string/jumbo v4, "startIMSDeviceConfigService : GCI"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    const/4 v0, 0x1

    .line 421
    const/4 v1, 0x1

    .line 423
    :cond_a
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v4, :cond_b

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK_LAB:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_c

    .line 424
    :cond_b
    const/4 v0, 0x0

    .line 425
    const-string/jumbo v4, "startIMSDeviceConfigService : ConfigService is disabled for O2U"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    :cond_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "startIMSDeviceConfigService : ConfigService ["

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, "], Nsds["

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 430
    const v4, 0x14010001

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",DC:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ",NSDS:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 432
    if-nez v0, :cond_e

    if-eqz v1, :cond_d

    goto :goto_3

    .line 442
    :cond_d
    invoke-static {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->stopVsimService(Landroid/content/Context;)V

    goto :goto_4

    .line 434
    :cond_e
    :goto_3
    invoke-static {p0}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->startVsimService(Landroid/content/Context;)V

    .line 435
    if-eqz v0, :cond_f

    .line 436
    invoke-static {p0, v3}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigService;->startEntitlementConfigService(Landroid/content/Context;I)V

    .line 438
    :cond_f
    if-eqz v1, :cond_10

    .line 439
    invoke-static {p0, v3}, Lcom/sec/internal/ims/entitlement/nsds/NSDSMultiSimService;->startNsdsMultiSimService(Landroid/content/Context;I)V

    .line 444
    :cond_10
    :goto_4
    return-void
.end method

.method private unregisterDeviceReadyReceiver()V
    .locals 3

    .line 189
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mDeviceReadyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 192
    goto :goto_0

    .line 190
    :catch_0
    move-exception v0

    .line 191
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unregisterDeviceReadyReceiver: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NSDSSimEventManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method


# virtual methods
.method public getSimManager(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 3
    .param p1, "imsi"    # Ljava/lang/String;

    .line 138
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 139
    .local v1, "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 140
    return-object v1

    .line 142
    .end local v1    # "simManager":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 143
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;
    .locals 3
    .param p1, "simSlot"    # I

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 148
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 149
    return-object v1

    .line 151
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 152
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SimManager["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "] is not exist. Return null.."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NSDSSimEventManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NSDSSimEventManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "could not match any message type:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 205
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 206
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->onSimSubscribeIdChanged(Landroid/telephony/SubscriptionInfo;)V

    .line 207
    goto :goto_0

    .line 201
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :cond_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 202
    .restart local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->onEventSimReady(I)V

    .line 203
    nop

    .line 212
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :goto_0
    return-void
.end method

.method public registerSimEventMessenger(Landroid/os/Messenger;I)V
    .locals 4
    .param p1, "messenger"    # Landroid/os/Messenger;
    .param p2, "simSlot"    # I

    .line 157
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    monitor-enter v0

    .line 158
    if-nez p1, :cond_0

    .line 159
    :try_start_0
    const-string v1, "NSDSSimEventManager"

    const-string/jumbo v2, "registerSimEventMessenger: null messenger"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    monitor-exit v0

    return-void

    .line 162
    :cond_0
    const-string v1, "NSDSSimEventManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "registerSimEventMessenger size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 164
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->notifyLazySimReady(Landroid/os/Messenger;I)V

    .line 167
    monitor-exit v0

    .line 168
    return-void

    .line 167
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unregisterSimEventMessenger(Landroid/os/Messenger;)V
    .locals 4
    .param p1, "evtMessenger"    # Landroid/os/Messenger;

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    monitor-enter v0

    .line 172
    if-nez p1, :cond_0

    .line 173
    :try_start_0
    const-string v1, "NSDSSimEventManager"

    const-string/jumbo v2, "unregisterSimEventMessenger: messenger null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    monitor-exit v0

    return-void

    .line 176
    :cond_0
    const-string v1, "NSDSSimEventManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "unregisterSimEventMessenger: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/nsds/NSDSSimEventManager;->mSimEvtMessengers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 178
    monitor-exit v0

    .line 179
    return-void

    .line 178
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
