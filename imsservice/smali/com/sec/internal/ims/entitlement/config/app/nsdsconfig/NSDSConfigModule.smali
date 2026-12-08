.class public Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;
.super Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;
.source "NSDSConfigModule.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mContentObserver:Landroid/database/ContentObserver;

.field private mContext:Landroid/content/Context;

.field private mEntitlementConfigImpl:Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;

.field private mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/imsservice/SimManager;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "simManager"    # Lcom/sec/internal/ims/imsservice/SimManager;

    .line 58
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/config/EntitlementConfigModuleBase;-><init>(Landroid/os/Looper;)V

    .line 40
    new-instance v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule$1;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule$1;-><init>(Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContentObserver:Landroid/database/ContentObserver;

    .line 59
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    .line 60
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 61
    new-instance v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSDeviceConfigImpl;

    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->getLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-direct {v0, v1, v2, v3}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSDeviceConfigImpl;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/imsservice/SimManager;)V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mEntitlementConfigImpl:Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;

    .line 62
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->registerContentObserver()V

    .line 63
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->init()V

    .line 64
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 33
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;)Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;

    .line 33
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;

    move-result-object v0

    return-object v0
.end method

.method private getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/MnoNsdsConfigStrategyCreator;->getMnoStrategy(I)Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;

    move-result-object v0

    return-object v0
.end method

.method private otherSimInProgress(I)Z
    .locals 7
    .param p1, "simSlot"    # I

    .line 152
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Check otherSimInProgress"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 154
    .local v0, "simamanger":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 155
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    .line 156
    .local v3, "simindex":I
    if-eq v3, p1, :cond_0

    .line 157
    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    .line 158
    .local v4, "deviceUid":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    const-string v6, "device_config_state"

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 160
    .local v5, "devicestate":Ljava/lang/String;
    if-eqz v5, :cond_0

    .line 161
    const-string v6, "deviceconfig_in_progress"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 162
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "otherSimInProgress... pending device config"

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    const/4 v1, 0x1

    return v1

    .line 166
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v3    # "simindex":I
    .end local v4    # "deviceUid":Ljava/lang/String;
    .end local v5    # "devicestate":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 167
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method private registerContentObserver()V
    .locals 4

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/entitlement/config/contracts/EntitlementConfigContract$DeviceConfig;->CONTENT_URI:Landroid/net/Uri;

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContentObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/ims/extensions/Extensions$Settings$Global;->DEVICE_PROVISIONED:Ljava/lang/String;

    .line 70
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContentObserver:Landroid/database/ContentObserver;

    .line 69
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 71
    return-void
.end method


# virtual methods
.method public forceConfigUpdate()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mEntitlementConfigImpl:Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x12

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;->getDeviceConfig(Ljava/lang/String;I)V

    .line 129
    return-void
.end method

.method public onDeviceReady()V
    .locals 12

    .line 86
    invoke-virtual {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->start()V

    .line 87
    invoke-direct {p0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->getMnoNsdsStrategy()Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;

    move-result-object v0

    .line 88
    .local v0, "mnoNsdsStrategy":Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;
    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/strategy/IMnoNsdsConfigStrategy;->isDeviceProvisioned()Z

    move-result v1

    if-nez v1, :cond_0

    .line 89
    sget-object v1, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Waiting for OOBE setup complete..."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return-void

    .line 92
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    .line 93
    .local v1, "slotIndex":I
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v8

    .line 94
    .local v8, "deviceId":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isSimSwapPending(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    .line 96
    .local v9, "isSwapped":Z
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    const-string v3, "device_config_state"

    invoke-static {v2, v8, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 98
    .local v10, "devicestate":Ljava/lang/String;
    if-eqz v10, :cond_1

    .line 99
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onDeviceReady... reset deviceconfig_state"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v8, v3}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->remove(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    :cond_1
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->otherSimInProgress(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 104
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Waiting for other SIM operation until 5sec"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    move-object v11, v2

    .line 106
    .local v11, "extras":Landroid/os/Bundle;
    const-string v2, "com.sec.vsim.ericssonnsds.SIM_SLOT_IDX"

    invoke-virtual {v11, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 107
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    const-wide/16 v6, 0x1388

    const-string v4, "com.sec.vsim.ericssonnsds.RETRY_DEVICE_CONFIG"

    move v3, v1

    move-object v5, v11

    invoke-static/range {v2 .. v7}, Lcom/sec/internal/ims/entitlement/util/IntentScheduler;->scheduleTimer(Landroid/content/Context;ILjava/lang/String;Landroid/os/Bundle;J)V

    .line 109
    return-void

    .line 112
    .end local v11    # "extras":Landroid/os/Bundle;
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    const-string v4, "deviceconfig_in_progress"

    invoke-static {v2, v8, v3, v4}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    if-eqz v9, :cond_5

    .line 117
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    const-string v3, "Jansky"

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    .line 118
    const-string v3, "JanskyPhase2"

    invoke-static {v2, v3, v1}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 121
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v8}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->clearSimSwapPending(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 119
    :cond_4
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Waiting for SIM swap handled by NSDSMultiSimService..."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    :cond_5
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mEntitlementConfigImpl:Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;->getDeviceConfig(Ljava/lang/String;I)V

    .line 125
    return-void
.end method

.method public onSimReady(Z)V
    .locals 3
    .param p1, "isSwapped"    # Z

    .line 75
    sget-object v0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSimReady: isSwapped "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    if-eqz p1, :cond_0

    .line 77
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    .line 78
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v1

    .line 77
    const-string/jumbo v2, "prev_imsi"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->getPrefForSlot(Landroid/content/Context;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 79
    .local v0, "prevImsi":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 80
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/config/persist/EntitlementConfigDBHelper;->deleteConfig(Landroid/content/Context;Ljava/lang/String;)V

    .line 83
    .end local v0    # "prevImsi":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public retriveAkaToken()V
    .locals 6

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v0

    .line 133
    .local v0, "slotIndex":I
    iget-object v1, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/entitlement/util/DeviceIdHelper;->getDeviceId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 134
    .local v1, "deviceId":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->isSimSwapPending(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 136
    .local v2, "isSwapped":Z
    if-eqz v2, :cond_2

    .line 137
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    const-string v4, "Jansky"

    invoke-static {v3, v4, v0}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    .line 138
    const-string v4, "JanskyPhase2"

    invoke-static {v3, v4, v0}, Lcom/sec/internal/ims/entitlement/util/EntCscFeatureDetector;->checkVSimFeatureEnabled(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mContext:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/sec/internal/ims/entitlement/nsds/ericssonnsds/persist/NSDSSharedPrefHelper;->clearSimSwapPending(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 139
    :cond_1
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Waiting for SIM swap handled by NSDSMultiSimService..."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mEntitlementConfigImpl:Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;

    iget-object v4, p0, Lcom/sec/internal/ims/entitlement/config/app/nsdsconfig/NSDSConfigModule;->mSimManager:Lcom/sec/internal/ims/imsservice/SimManager;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x13

    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/entitlement/config/IEntitlementConfig;->getDeviceConfig(Ljava/lang/String;I)V

    .line 145
    return-void
.end method
