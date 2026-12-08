.class public final Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;
.super Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;
.source "VzwUPStrategy.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private lastNetworkType:I

.field private mDiscoveryModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field private final mForceRefreshRemoteCapa:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sec/internal/ims/im/ImError;",
            ">;"
        }
    .end annotation
.end field

.field private mIsCapDiscoveryOption:Z

.field private mIsEABEnabled:Z

.field private mIsLocalConfigUsed:Z

.field private mIsVLTEnabled:Z

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 81
    const-class v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/DefaultUPMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 82
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mForceRefreshRemoteCapa:Ljava/util/HashSet;

    .line 88
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsVLTEnabled:Z

    .line 89
    iput-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsEABEnabled:Z

    .line 90
    iput-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsCapDiscoveryOption:Z

    .line 96
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    .line 97
    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 100
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mDiscoveryModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 102
    nop

    .line 103
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 102
    const-string v1, "omadm/./3GPP_IMS/VOLTE_ENABLED"

    invoke-static {p1, v1, v0, p2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsVLTEnabled:Z

    .line 104
    nop

    .line 105
    nop

    .line 104
    const-string v1, "omadm/./3GPP_IMS/EAB_SETTING"

    invoke-static {p1, v1, v0, p2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsEABEnabled:Z

    .line 106
    nop

    .line 107
    nop

    .line 106
    const-string v1, "omadm/./3GPP_IMS/CAP_DISCOVERY"

    invoke-static {p1, v1, v0, p2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsCapDiscoveryOption:Z

    .line 108
    invoke-direct {p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->init()V

    .line 109
    return-void
.end method

.method private init()V
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mForceRefreshRemoteCapa:Ljava/util/HashSet;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 113
    return-void
.end method

.method private isCapCacheExpired(Lcom/sec/ims/options/Capabilities;J)Z
    .locals 9
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "cacheInfoExpiry"    # J

    .line 460
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 461
    sget-object v1, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "isCapCacheExpired: Capability is null"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 462
    return v0

    .line 465
    :cond_0
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 466
    .local v1, "current":Ljava/util/Date;
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v4

    .line 467
    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    mul-long/2addr v4, p2

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    if-lez v2, :cond_1

    const/4 v0, 0x1

    .line 470
    .local v0, "isCapCacheExpired":Z
    :cond_1
    if-eqz v0, :cond_2

    .line 471
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->resetFeatures()V

    .line 472
    sget-object v2, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isCapCacheExpired: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " current "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " timestamp "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " diff "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 472
    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 477
    :cond_2
    return v0
.end method


# virtual methods
.method public changeServiceDescription()V
    .locals 3

    .line 670
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v2, "changeServiceDescription: VoLTE Capabilities Discovery"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 671
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_PRESENCE_DISCOVERY:I

    int-to-long v0, v0

    const-string v2, "VoLTE Capabilities Discovery"

    invoke-static {v0, v1, v2}, Lcom/sec/ims/presence/ServiceTuple;->setServiceDescription(JLjava/lang/String;)V

    .line 673
    return-void
.end method

.method public checkCapDiscoveryOption()Z
    .locals 7

    .line 632
    const/4 v0, 0x1

    .line 633
    .local v0, "result":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v1

    .line 634
    .local v1, "networkType":I
    invoke-static {v1}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkEnumType(I)Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    move-result-object v2

    .line 636
    .local v2, "netExtType":Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;
    sget-object v3, Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;->NETWORK_TYPE_LTE:Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    if-ne v2, v3, :cond_0

    .line 637
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsCapDiscoveryOption:Z

    .line 638
    sget-object v3, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "return CapDiscoveryOption: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 640
    :cond_0
    return v0
.end method

.method public checkCapability(Ljava/util/Set;J)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 19
    .param p2, "features"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;J)",
            "Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;"
        }
    .end annotation

    .line 293
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v3

    .line 294
    .local v3, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v4, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    .line 295
    .local v4, "phoneId":I
    if-nez v3, :cond_0

    .line 296
    sget-object v5, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v6, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v7, "checkCapability: capDiscModule is null"

    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 297
    new-instance v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v6, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v5

    .line 300
    :cond_0
    const/4 v5, 0x0

    .line 301
    .local v5, "isCapAlwaysOn":Z
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->getImModule()Lcom/sec/internal/ims/im/ImModule;

    move-result-object v6

    .line 302
    .local v6, "module":Lcom/sec/internal/ims/im/ImModule;
    if-eqz v6, :cond_1

    .line 303
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->isImCapAlwaysOn()Z

    move-result v5

    .line 305
    :cond_1
    sget-object v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v8, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "checkCapability: isCapAlwaysOn = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 307
    const-string/jumbo v7, "xx"

    const-string v8, ",NOCAP,"

    const-string v9, ","

    const-string v11, ""

    const-string v12, ": isAvailable="

    if-eqz v5, :cond_b

    .line 308
    invoke-interface/range {p1 .. p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/ims/util/ImsUri;

    .line 309
    .local v14, "uri":Lcom/sec/ims/util/ImsUri;
    sget-object v15, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    invoke-virtual {v3, v14, v15, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v15

    .line 313
    .local v15, "caps":Lcom/sec/ims/options/Capabilities;
    if-eqz v15, :cond_2

    invoke-virtual {v15}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v16

    sget v10, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    move-object/from16 v18, v11

    int-to-long v10, v10

    cmp-long v10, v16, v10

    if-nez v10, :cond_3

    .line 314
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v10

    sget-object v11, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->SIMPLE_IM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-ne v10, v11, :cond_3

    .line 315
    new-instance v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v8, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v7, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v7

    .line 313
    :cond_2
    move-object/from16 v18, v11

    .line 316
    :cond_3
    if-eqz v15, :cond_5

    .line 317
    invoke-virtual {v15}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-virtual {v0, v15, v1, v2}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->hasOneOfFeatures(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_1

    .line 331
    .end local v14    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v15    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_4
    move-object/from16 v11, v18

    goto :goto_0

    .line 319
    .restart local v14    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v15    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_5
    :goto_1
    sget-object v10, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v11, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v5

    .end local v5    # "isCapAlwaysOn":Z
    .local v16, "isCapAlwaysOn":Z
    const-string v5, "checkCapability: No capabilities for "

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v5

    if-eqz v5, :cond_6

    if-eqz v14, :cond_6

    invoke-virtual {v14}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_6
    move-object v5, v14

    :goto_2
    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 321
    if-nez v15, :cond_7

    move-object/from16 v5, v18

    goto :goto_3

    :cond_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_3
    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 319
    invoke-static {v10, v11, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 322
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 323
    if-eqz v14, :cond_8

    invoke-virtual {v14}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v7

    :cond_8
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 322
    const/high16 v7, 0x120b0000

    invoke-static {v7, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 324
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->isNonRcs(Lcom/sec/ims/options/Capabilities;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 325
    sget-object v5, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v7, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v8, "checkCapability: Non-RCS user"

    invoke-static {v5, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 326
    new-instance v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v5, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v5

    .line 328
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->getStrategyResponse()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v5

    return-object v5

    .line 331
    .end local v14    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v15    # "caps":Lcom/sec/ims/options/Capabilities;
    .end local v16    # "isCapAlwaysOn":Z
    .restart local v5    # "isCapAlwaysOn":Z
    :cond_a
    move/from16 v16, v5

    .end local v5    # "isCapAlwaysOn":Z
    .restart local v16    # "isCapAlwaysOn":Z
    goto/16 :goto_8

    .line 333
    .end local v16    # "isCapAlwaysOn":Z
    .restart local v5    # "isCapAlwaysOn":Z
    :cond_b
    move/from16 v16, v5

    move-object/from16 v18, v11

    .end local v5    # "isCapAlwaysOn":Z
    .restart local v16    # "isCapAlwaysOn":Z
    invoke-interface/range {p1 .. p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_11

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/ims/util/ImsUri;

    .line 334
    .local v10, "uri":Lcom/sec/ims/util/ImsUri;
    sget-object v11, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    invoke-virtual {v3, v10, v11, v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v11

    .line 338
    .local v11, "caps":Lcom/sec/ims/options/Capabilities;
    if-eqz v11, :cond_d

    .line 339
    invoke-virtual {v11}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v13

    if-eqz v13, :cond_d

    invoke-virtual {v0, v11, v1, v2}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->hasOneOfFeatures(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v13

    if-nez v13, :cond_c

    goto :goto_5

    .line 348
    .end local v10    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v11    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_c
    goto :goto_4

    .line 341
    .restart local v10    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v11    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_d
    :goto_5
    sget-object v5, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v13, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "isCapAlwaysOn is off checkCapability: No capabilities for "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v15

    if-eqz v15, :cond_e

    if-eqz v10, :cond_e

    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v15

    goto :goto_6

    :cond_e
    move-object v15, v10

    :goto_6
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 343
    if-nez v11, :cond_f

    move-object/from16 v12, v18

    goto :goto_7

    :cond_f
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v12

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_7
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 341
    invoke-static {v5, v13, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 344
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget v12, v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    if-eqz v10, :cond_10

    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v7

    :cond_10
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 344
    const/high16 v7, 0x120b0000

    invoke-static {v7, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 346
    new-instance v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v5, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v5

    .line 351
    .end local v10    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v11    # "caps":Lcom/sec/ims/options/Capabilities;
    :cond_11
    :goto_8
    new-instance v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v5, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v5
.end method

.method protected checkFtHttpCapability(Ljava/util/Set;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)Z"
        }
    .end annotation

    .line 200
    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v0

    .line 201
    .local v0, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    .line 202
    .local v1, "phoneId":I
    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 203
    sget-object v3, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v5, "checkFtHttpCapability: capDiscModule is null"

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 204
    return v2

    .line 207
    :cond_0
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/util/ImsUri;

    .line 208
    .local v4, "uri":Lcom/sec/ims/util/ImsUri;
    sget-object v5, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    invoke-virtual {v0, v4, v5, v1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v5

    .line 210
    .local v5, "capx":Lcom/sec/ims/options/Capabilities;
    sget-object v6, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "checkFtHttpCapability, capx: = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    :goto_1
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 211
    if-eqz v5, :cond_3

    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    invoke-virtual {v5, v6}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 212
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_2

    .line 216
    .end local v4    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v5    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_2
    goto :goto_0

    .line 213
    .restart local v4    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v5    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_3
    :goto_2
    sget-object v3, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v6, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v7, "No FT HTTP capability"

    invoke-static {v3, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 214
    return v2

    .line 217
    .end local v4    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v5    # "capx":Lcom/sec/ims/options/Capabilities;
    :cond_4
    const/4 v2, 0x1

    return v2
.end method

.method public checkNeedParsing(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "number"    # Ljava/lang/String;

    .line 623
    if-eqz p1, :cond_1

    const-string v0, "*67"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "*82"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 624
    :cond_0
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 625
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string/jumbo v2, "parsing for special character"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 627
    :cond_1
    return-object p1
.end method

.method public forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V
    .locals 8
    .param p2, "remoteOnline"    # Z
    .param p3, "error"    # Lcom/sec/internal/ims/im/ImError;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;Z",
            "Lcom/sec/internal/ims/im/ImError;",
            ")V"
        }
    .end annotation

    .line 173
    .local p1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->getCapDiscModule()Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    move-result-object v6

    .line 174
    .local v6, "capDiscModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    iget v7, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    .line 175
    .local v7, "phoneId":I
    if-nez v6, :cond_0

    .line 176
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v2, "forceRefreshCapability: capDiscModule is null"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 177
    return-void

    .line 180
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v2, "forceRefreshCapability"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 181
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "forceRefreshCapability: uris "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    if-eqz p2, :cond_1

    .line 183
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 184
    .local v1, "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    or-int/2addr v0, v3

    int-to-long v3, v0

    move-object v0, v6

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;

    .line 187
    return-void

    .line 190
    .end local v1    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_1
    if-eqz p3, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mForceRefreshRemoteCapa:Ljava/util/HashSet;

    invoke-virtual {v0, p3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 191
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 192
    .restart local v1    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    or-int/2addr v0, v3

    int-to-long v3, v0

    move-object v0, v6

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/util/List;Lcom/sec/ims/options/CapabilityRefreshType;JI)[Lcom/sec/ims/options/Capabilities;

    .line 196
    .end local v1    # "urilist":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_2
    return-void
.end method

.method public getRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .locals 3
    .param p1, "currentRetryCount"    # I
    .param p2, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 157
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/im/ImError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 159
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRetryStrategy MSRP_SESSION_DOES_NOT_EXIST; currentRetryCount= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_SESSION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 162
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/im/ImError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_1

    .line 164
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRetryStrategy FORBIDDEN_NO_WARNING_HEADER; currentRetryCount= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_REGI:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0

    .line 168
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    return-object v0
.end method

.method public getThrottledDelay(J)J
    .locals 2
    .param p1, "delay"    # J

    .line 720
    const-wide/16 v0, 0x3

    add-long/2addr v0, p1

    return-wide v0
.end method

.method public handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 684
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->MSRP_UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 686
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0

    .line 688
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->isSlmEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 689
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    :goto_0
    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 688
    return-object v0
.end method

.method public handlePresenceFailure(Lcom/sec/internal/ims/presence/PresenceFailureReason;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;
    .locals 5
    .param p1, "errorReason"    # Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .param p2, "isPublish"    # Z

    .line 694
    const/4 v0, 0x1

    new-array v1, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->FORBIDDEN:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 695
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_FORBIDDEN:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 696
    :cond_0
    new-array v1, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_PROVISIONED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 697
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_NOT_PROVISIONED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 698
    :cond_1
    new-array v1, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 699
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_AT_NOT_REGISTERED:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 700
    :cond_2
    new-array v1, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 701
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NOT_FOUND:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 702
    :cond_3
    new-array v1, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v2, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 703
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUEST_TIMEOUT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 704
    :cond_4
    const/4 v1, 0x2

    new-array v2, v1, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v4, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT_RETRY:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v4, v2, v3

    sget-object v4, Lcom/sec/internal/ims/presence/PresenceFailureReason;->CONDITIONAL_REQUEST_FAILED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v4, v2, v0

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 705
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_REQUIRE_FULL_PUBLISH:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 706
    :cond_5
    new-array v2, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v4, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v4, v2, v3

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 707
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 708
    :cond_6
    const/4 v2, 0x3

    new-array v2, v2, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v4, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVER_INTERNAL_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v4, v2, v3

    sget-object v4, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v4, v2, v0

    sget-object v4, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DECLINE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v4, v2, v1

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 709
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_RETRY_EXP_BACKOFF:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 710
    :cond_7
    new-array v0, v0, [Lcom/sec/internal/ims/presence/PresenceFailureReason;

    sget-object v1, Lcom/sec/internal/ims/presence/PresenceFailureReason;->NO_RESPONSE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    aput-object v1, v0, v3

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/presence/PresenceFailureReason;->isOneOf([Lcom/sec/internal/ims/presence/PresenceFailureReason;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 711
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_NO_RESPONSE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0

    .line 713
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;->PRESENCE_DISABLE_MODE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$PresenceStatusCode;

    return-object v0
.end method

.method public handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .locals 6
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
    .param p2, "currentRetryCount"    # I
    .param p3, "retryAfter"    # I
    .param p4, "newContact"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p6, "isSlmMessage"    # Z
    .param p7, "isFtHttp"    # Z

    .line 134
    invoke-static {p5}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChatIdBasedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 135
    if-eqz p6, :cond_0

    .line 136
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->handleSlmFailure(Lcom/sec/internal/ims/im/ImError;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v0

    return-object v0

    .line 138
    :cond_0
    move-object v0, p0

    move v1, p2

    move-object v2, p1

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->getRetryStrategy(ILcom/sec/internal/ims/im/ImError;ILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v0

    .line 140
    .local v0, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v0, v1, :cond_2

    .line 141
    invoke-virtual {p0, p1, p5}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v1

    .line 142
    .local v1, "response":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    if-eqz p7, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v2, v3, :cond_1

    .line 143
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    move-object v1, v2

    .line 145
    :cond_1
    return-object v1

    .line 147
    .end local v1    # "response":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    :cond_2
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v1

    .line 151
    .end local v0    # "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    :cond_3
    new-instance v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    return-object v0
.end method

.method public isCapabilityValidUri(Lcom/sec/ims/util/ImsUri;)Z
    .locals 11
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 222
    const-string v0, "US"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 223
    return v1

    .line 226
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasUriBotPlatform(Lcom/sec/ims/util/ImsUri;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 227
    return v3

    .line 229
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v2

    .line 233
    .local v2, "msdn":Ljava/lang/String;
    invoke-static {}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getInstance()Lcom/google/i18n/phonenumbers/PhoneNumberUtil;

    move-result-object v4

    .line 235
    .local v4, "phoneUtil":Lcom/google/i18n/phonenumbers/PhoneNumberUtil;
    :try_start_0
    invoke-virtual {v4, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v5

    .line 236
    .local v5, "phonenumber":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    invoke-virtual {v4, v5}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->isPossibleNumberWithReason(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;)Lcom/google/i18n/phonenumbers/PhoneNumberUtil$ValidationResult;

    move-result-object v6

    .line 238
    .local v6, "result":Lcom/google/i18n/phonenumbers/PhoneNumberUtil$ValidationResult;
    sget-object v7, Lcom/google/i18n/phonenumbers/PhoneNumberUtil$ValidationResult;->IS_POSSIBLE:Lcom/google/i18n/phonenumbers/PhoneNumberUtil$ValidationResult;

    if-eq v6, v7, :cond_4

    .line 239
    sget-object v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isCapabilityValidUri: msdn "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    sget-object v7, Lcom/google/i18n/phonenumbers/PhoneNumberUtil$ValidationResult;->TOO_LONG:Lcom/google/i18n/phonenumbers/PhoneNumberUtil$ValidationResult;

    if-ne v6, v7, :cond_3

    .line 241
    if-eqz v2, :cond_2

    const-string v7, "+1"

    invoke-virtual {v2, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xc

    if-ge v7, v8, :cond_4

    .line 242
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: Impossible too long phone number"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 243
    return v1

    .line 246
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: Impossible phone number"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 247
    return v1

    .line 250
    :cond_4
    invoke-virtual {v5}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->clearCountryCode()Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    .line 251
    invoke-virtual {v5}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getNationalNumber()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v5, v7

    .line 257
    .end local v6    # "result":Lcom/google/i18n/phonenumbers/PhoneNumberUtil$ValidationResult;
    .local v5, "number":Ljava/lang/String;
    nop

    .line 260
    if-eqz v5, :cond_9

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x3

    if-le v6, v7, :cond_9

    .line 261
    invoke-virtual {v5, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 262
    .local v6, "areaCode":Ljava/lang/String;
    const-string v8, "900"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x38

    const/4 v10, 0x2

    if-ne v8, v9, :cond_5

    .line 263
    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-virtual {v6, v10}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v8, v9, :cond_5

    goto :goto_1

    .line 267
    :cond_5
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v8, v7, :cond_6

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x31

    if-ne v7, v8, :cond_6

    .line 268
    invoke-virtual {v5, v10}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-ne v7, v8, :cond_6

    .line 269
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: X11 contact. invalid request"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 270
    return v1

    .line 272
    .end local v6    # "areaCode":Ljava/lang/String;
    :cond_6
    nop

    .line 278
    :try_start_1
    invoke-virtual {v4, v2, v0}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getCountryCode()I

    move-result v6

    .line 280
    .local v6, "countryCode":I
    if-ne v6, v3, :cond_7

    invoke-static {v2, v0}, Lcom/sec/internal/ims/util/UriUtil;->isShortCode(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 281
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v7, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v8, "isCapabilityValidUri: ShortCode. invalid request"

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 282
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isCapabilityValidUri: ShortCode msdn "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_1 .. :try_end_1} :catch_0

    .line 283
    return v1

    .line 287
    .end local v6    # "countryCode":I
    :cond_7
    goto :goto_0

    .line 285
    :catch_0
    move-exception v0

    .line 286
    .local v0, "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    invoke-virtual {v0}, Lcom/google/i18n/phonenumbers/NumberParseException;->printStackTrace()V

    .line 288
    .end local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    :goto_0
    return v3

    .line 264
    .local v6, "areaCode":Ljava/lang/String;
    :cond_8
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v7, "isCapabilityValidUri: 900 8YY contact. invalid request"

    invoke-static {v0, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 265
    return v1

    .line 273
    .end local v6    # "areaCode":Ljava/lang/String;
    :cond_9
    return v1

    .line 252
    .end local v5    # "number":Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 253
    .restart local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Not a valid number. NumberParseException was thrown: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 254
    invoke-virtual {v3, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 256
    return v1
.end method

.method public isCustomizedFeature(J)Z
    .locals 3
    .param p1, "featureCapability"    # J

    .line 117
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_VIA_SMS:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 118
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->getImModule()Lcom/sec/internal/ims/im/ImModule;

    move-result-object v0

    .line 119
    .local v0, "module":Lcom/sec/internal/ims/im/ImModule;
    if-eqz v0, :cond_0

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    .line 121
    .end local v0    # "module":Lcom/sec/internal/ims/im/ImModule;
    :cond_1
    return v1
.end method

.method public isLocalConfigUsed()Z
    .locals 4

    .line 652
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isLocalConfigUsed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsLocalConfigUsed:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 653
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsLocalConfigUsed:Z

    return v0
.end method

.method public isNonRcs(Lcom/sec/ims/options/Capabilities;)Z
    .locals 5
    .param p1, "caps"    # Lcom/sec/ims/options/Capabilities;

    .line 355
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 356
    return v0

    .line 357
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v1

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v3, v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_2

    .line 358
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v1

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v3, v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    goto :goto_0

    .line 361
    :cond_1
    const/4 v0, 0x0

    return v0

    .line 359
    :cond_2
    :goto_0
    return v0
.end method

.method public isPresenceReadyToRequest(ZZ)Z
    .locals 1
    .param p1, "ownInfoPublished"    # Z
    .param p2, "paralysed"    # Z

    .line 665
    if-eqz p1, :cond_0

    if-nez p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRevocationAvailableMessage(Lcom/sec/internal/ims/im/MessageBase;)Z
    .locals 1
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 126
    const/4 v0, 0x0

    return v0
.end method

.method public isSubscribeThrottled(Lcom/sec/internal/ims/presence/PresenceModule$Subscription;JZZ)Z
    .locals 9
    .param p1, "s"    # Lcom/sec/internal/ims/presence/PresenceModule$Subscription;
    .param p2, "millis"    # J
    .param p4, "isAvailFetch"    # Z
    .param p5, "isAlwaysForce"    # Z

    .line 562
    const/4 v0, 0x0

    if-eqz p5, :cond_0

    .line 563
    sget-object v1, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string/jumbo v3, "refresh type is always force."

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 564
    return v0

    .line 566
    :cond_0
    if-eqz p4, :cond_2

    .line 567
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_PERIODIC:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-eq v1, v2, :cond_1

    .line 568
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getRequestType()Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;->REQUEST_TYPE_CONTACT_CHANGE:Lcom/sec/internal/ims/options/ICapabilityExchangeControl$RequestType;

    if-ne v1, v2, :cond_2

    .line 569
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "isSubscribeThrottled: avail fetch after poll, not throttled"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 570
    return v0

    .line 573
    :cond_2
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 574
    .local v1, "current":Ljava/util/Date;
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 576
    .local v2, "offset":J
    sget-object v4, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isSubscribeThrottled: interval from "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 577
    invoke-virtual {p1}, Lcom/sec/internal/ims/presence/PresenceModule$Subscription;->getTimestamp()Ljava/util/Date;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", offset "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " sourceThrottlePublish "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 576
    invoke-static {v4, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 580
    cmp-long v4, v2, p2

    if-gez v4, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method public isTdelay(J)J
    .locals 12
    .param p1, "delay"    # J

    .line 487
    const-string/jumbo v0, "ro.ril.svlte1x"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 488
    .local v0, "isSVLTEDevice":Z
    const-wide/16 v1, 0x0

    if-nez v0, :cond_2

    const-wide/16 v3, 0x1

    cmp-long v5, p1, v3

    if-gez v5, :cond_0

    goto :goto_0

    .line 493
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v5

    .line 494
    .local v5, "networkType":I
    invoke-static {v5}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkEnumType(I)Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    move-result-object v6

    .line 495
    .local v6, "netExtType":Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;
    iget v7, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->lastNetworkType:I

    invoke-static {v7}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkEnumType(I)Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    move-result-object v7

    .line 496
    .local v7, "lastNetExtType":Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;
    sget-object v8, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v9, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "SRLTE, current network: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, ", last network type : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 498
    iput v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->lastNetworkType:I

    .line 500
    sget-object v8, Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;->NETWORK_TYPE_EHRPD:Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    if-ne v7, v8, :cond_1

    sget-object v8, Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;->NETWORK_TYPE_LTE:Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    if-ne v6, v8, :cond_1

    .line 502
    sub-long v1, p1, v3

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    return-wide v1

    .line 504
    :cond_1
    return-wide v1

    .line 489
    .end local v5    # "networkType":I
    .end local v6    # "netExtType":Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;
    .end local v7    # "lastNetExtType":Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;
    :cond_2
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SVLTE: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", delay: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 490
    return-wide v1
.end method

.method public needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z
    .locals 2
    .param p1, "result"    # Lcom/sec/internal/ims/options/CapExResult;
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p3, "features"    # J
    .param p5, "cacheInfoExpiry"    # J

    .line 368
    if-eqz p2, :cond_0

    .line 369
    sget-object v0, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_OTHER:Lcom/sec/ims/options/Capabilities$FetchType;

    invoke-virtual {p2, v0}, Lcom/sec/ims/options/Capabilities;->setFetchType(Lcom/sec/ims/options/Capabilities$FetchType;)V

    .line 371
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->USER_NOT_FOUND:Lcom/sec/internal/ims/options/CapExResult;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_1

    .line 372
    return v1

    .line 374
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/options/CapExResult;->FAILURE:Lcom/sec/internal/ims/options/CapExResult;

    if-ne p1, v0, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 375
    invoke-direct {p0, p2, p5, p6}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->isCapCacheExpired(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v0

    return v0

    .line 377
    :cond_2
    return v1
.end method

.method public needPoll(Lcom/sec/ims/options/Capabilities;J)Z
    .locals 1
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "capInfoExpiry"    # J

    .line 482
    const/4 v0, 0x1

    return v0
.end method

.method public needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z
    .locals 6
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "capInfoExpiry"    # J
    .param p5, "capCacheExpiry"    # J

    .line 383
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mDiscoveryModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 384
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->hasVideoOwnCapability()Z

    move-result v0

    if-nez v0, :cond_0

    .line 385
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: no video, return false"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 386
    return v1

    .line 388
    :cond_0
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v0, :cond_1

    .line 389
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: availability fetch disabled, no refresh"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 390
    return v1

    .line 391
    :cond_1
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    const/4 v2, 0x1

    if-ne p2, v0, :cond_2

    .line 392
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: availability fetch forced, refresh"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 393
    return v2

    .line 395
    :cond_2
    if-nez p1, :cond_4

    .line 396
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "needRefresh: capability is null, type "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 397
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_UCE:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne p2, v0, :cond_3

    move v1, v2

    :cond_3
    return v1

    .line 399
    :cond_4
    invoke-direct {p0, p1, p5, p6}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->isCapCacheExpired(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v0

    if-nez v0, :cond_8

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    .line 400
    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 404
    :cond_5
    invoke-virtual {p1, p3, p4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v0

    if-nez v0, :cond_7

    .line 405
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFetchType()Lcom/sec/ims/options/Capabilities$FetchType;

    move-result-object v0

    sget-object v3, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_POLL:Lcom/sec/ims/options/Capabilities$FetchType;

    if-ne v0, v3, :cond_6

    goto :goto_0

    .line 411
    :cond_6
    return v1

    .line 406
    :cond_7
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "needRefresh: cache expired or fetch after poll("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFetchType()Lcom/sec/ims/options/Capabilities$FetchType;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "), refresh"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 406
    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 408
    sget-object v0, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_OTHER:Lcom/sec/ims/options/Capabilities$FetchType;

    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->setFetchType(Lcom/sec/ims/options/Capabilities$FetchType;)V

    .line 409
    return v2

    .line 401
    :cond_8
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: fetch-blocked capabilities, no refresh"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 402
    return v1
.end method

.method public needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJJJ)Z
    .locals 14
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "refreshType"    # Lcom/sec/ims/options/CapabilityRefreshType;
    .param p3, "capInfoExpiry"    # J
    .param p5, "serviceAvailabilityInfoExpiry"    # J
    .param p7, "capCacheExpiry"    # J
    .param p9, "msgCapvalidity"    # J

    .line 418
    move-object v7, p0

    move-object v8, p1

    move-object/from16 v9, p2

    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "needRefresh: mIsLocalConfigUsed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsLocalConfigUsed:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 419
    iget-boolean v0, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsLocalConfigUsed:Z

    if-eqz v0, :cond_0

    .line 420
    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move-wide/from16 v5, p7

    invoke-virtual/range {v0 .. v6}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->needRefresh(Lcom/sec/ims/options/Capabilities;Lcom/sec/ims/options/CapabilityRefreshType;JJ)Z

    move-result v0

    return v0

    .line 422
    :cond_0
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    const/4 v1, 0x0

    if-ne v9, v0, :cond_1

    .line 423
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: availability fetch disabled, no refresh"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 424
    return v1

    .line 425
    :cond_1
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    const/4 v2, 0x1

    if-ne v9, v0, :cond_2

    .line 426
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: availability fetch forced, refresh"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 427
    return v2

    .line 429
    :cond_2
    if-nez v8, :cond_4

    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_UCE:Lcom/sec/ims/options/CapabilityRefreshType;

    if-eq v9, v0, :cond_3

    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne v9, v0, :cond_4

    .line 431
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: capability is null, refresh only for the refreshType"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 432
    return v2

    .line 433
    :cond_4
    if-nez v8, :cond_5

    .line 434
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needRefresh: capability is null, no refresh"

    invoke-static {v0, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 435
    return v1

    .line 437
    :cond_5
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    if-ne v9, v0, :cond_7

    .line 438
    move-wide/from16 v3, p3

    invoke-virtual {p1, v3, v4}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v0

    if-nez v0, :cond_6

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    .line 439
    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 440
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v5, "needRefresh: capInfo is expired or feature isn\'t updated, refresh"

    invoke-static {v0, v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 441
    return v2

    .line 437
    :cond_7
    move-wide/from16 v3, p3

    .line 443
    :cond_8
    move-wide/from16 v5, p7

    invoke-direct {p0, p1, v5, v6}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->isCapCacheExpired(Lcom/sec/ims/options/Capabilities;J)Z

    move-result v0

    if-nez v0, :cond_d

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    .line 444
    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_9

    move-wide/from16 v10, p5

    goto :goto_1

    .line 448
    :cond_9
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    if-eq v9, v0, :cond_a

    .line 449
    move-wide/from16 v10, p5

    invoke-virtual {p1, v10, v11}, Lcom/sec/ims/options/Capabilities;->isExpired(J)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_0

    .line 448
    :cond_a
    move-wide/from16 v10, p5

    .line 450
    :goto_0
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFetchType()Lcom/sec/ims/options/Capabilities$FetchType;

    move-result-object v0

    sget-object v12, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_POLL:Lcom/sec/ims/options/Capabilities$FetchType;

    if-ne v0, v12, :cond_c

    .line 451
    :cond_b
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "needRefresh: cache expired or fetch after poll("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFetchType()Lcom/sec/ims/options/Capabilities$FetchType;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, "), refresh"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 451
    invoke-static {v0, v1, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 453
    sget-object v0, Lcom/sec/ims/options/Capabilities$FetchType;->FETCH_TYPE_OTHER:Lcom/sec/ims/options/Capabilities$FetchType;

    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->setFetchType(Lcom/sec/ims/options/Capabilities$FetchType;)V

    .line 454
    return v2

    .line 456
    :cond_c
    return v1

    .line 443
    :cond_d
    move-wide/from16 v10, p5

    .line 445
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, v7, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v12, "needRefresh: fetch-blocked capabilities, no refresh"

    invoke-static {v0, v2, v12}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 446
    return v1
.end method

.method public needStopAutoRejoin(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 3
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;

    .line 677
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RETRY_FALLBACK:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RESTART_GC_CLOSED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SIZE_EXCEEDED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_ANONYMITY_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_DESTINATIONS:Lcom/sec/internal/ims/im/ImError;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/ImError;->isOneOf([Lcom/sec/internal/ims/im/ImError;)Z

    move-result v0

    return v0
.end method

.method public needUnpublish(I)Z
    .locals 8
    .param p1, "phoneId"    # I

    .line 536
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v0

    .line 537
    .local v0, "networkType":I
    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkEnumType(I)Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    move-result-object v1

    .line 538
    .local v1, "netExtType":Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;
    sget-object v2, Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;->NETWORK_TYPE_EHRPD:Lcom/sec/ims/extensions/TelephonyManagerExt$NetworkTypeExt;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 539
    sget-object v2, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v4, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "needUnpublish: network type: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 540
    return v3

    .line 543
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    const-string/jumbo v4, "volte"

    invoke-static {v2, v4, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v3

    .line 545
    .local v2, "isVoLteEnabled":Z
    :goto_0
    if-nez v2, :cond_2

    .line 546
    sget-object v3, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "needUnpublish: isVoLteEnabled: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 547
    return v4

    .line 549
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    const-string v6, "mmtel"

    invoke-static {v5, v6, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v4, :cond_3

    iget-object v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    .line 551
    const-string v6, "mmtel-video"

    invoke-static {v5, v6, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v4, :cond_3

    .line 553
    sget-object v3, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v6, "needUnpublish: mmtel/mmtel-video: off"

    invoke-static {v3, v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 554
    return v4

    .line 556
    :cond_3
    return v3
.end method

.method public needUnpublish(Lcom/sec/ims/ImsRegistration;Lcom/sec/ims/ImsRegistration;)Z
    .locals 6
    .param p1, "oldInfo"    # Lcom/sec/ims/ImsRegistration;
    .param p2, "newInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 521
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 522
    sget-object v1, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string v3, "needUnpublish: oldInfo: empty"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 523
    return v0

    .line 525
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v1

    .line 527
    .local v1, "voiceType":I
    sget-object v2, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "needUnpublish: getVoiceTechType: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 528
    if-nez v1, :cond_1

    const-string v5, "VOLTE"

    goto :goto_0

    :cond_1
    const-string v5, "CS"

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 527
    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 529
    const-string v2, "mmtel"

    invoke-virtual {p1, v2}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    const-string v5, "mmtel-video"

    if-nez v3, :cond_2

    invoke-virtual {p1, v5}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 530
    :cond_2
    invoke-virtual {p2, v2}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p2, v5}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    if-ne v1, v4, :cond_3

    move v0, v4

    goto :goto_1

    :cond_3
    nop

    .line 529
    :goto_1
    return v0
.end method

.method public startServiceBasedOnOmaDmNodes(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 610
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    const-string/jumbo v2, "startServiceBasedOnOmaDmNodes"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 611
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mDiscoveryModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    if-eqz v0, :cond_0

    .line 612
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "startServiceBasedOnOmaDmNodes: mIsVLTEnabled: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsVLTEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mIsEABEnabled: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsEABEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 614
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsVLTEnabled:Z

    if-nez v0, :cond_0

    .line 615
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mDiscoveryModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->clearCapabilitiesCache()V

    .line 616
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mDiscoveryModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->changeParalysed(ZI)V

    .line 619
    :cond_0
    return-void
.end method

.method public updateCapDiscoveryOption()V
    .locals 4

    .line 645
    iget-object v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    .line 646
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    .line 645
    const-string v3, "omadm/./3GPP_IMS/CAP_DISCOVERY"

    invoke-static {v0, v3, v1, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsCapDiscoveryOption:Z

    .line 647
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update CapDiscoveryOption: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsCapDiscoveryOption:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 648
    return-void
.end method

.method public updateFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J
    .locals 5
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "features"    # J
    .param p4, "result"    # Lcom/sec/internal/ims/options/CapExResult;

    .line 509
    if-eqz p1, :cond_1

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    .line 510
    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 514
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateFeatures: updated features "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 515
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    or-long/2addr v3, p2

    invoke-static {v3, v4}, Lcom/sec/ims/options/Capabilities;->dumpFeature(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 514
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 516
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v0

    or-long/2addr v0, p2

    return-wide v0

    .line 511
    :cond_1
    :goto_0
    return-wide p2
.end method

.method public updateLocalConfigUsedState(Z)V
    .locals 4
    .param p1, "useLocalConfig"    # Z

    .line 658
    sget-object v0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateLocalConfigUsedState: change mIsLocalConfigUsed("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsLocalConfigUsed:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ") to useLocalConfig("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 660
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsLocalConfigUsed:Z

    .line 661
    return-void
.end method

.method public updateOmaDmNodes(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 586
    const/4 v0, 0x0

    .line 588
    .local v0, "modified":Z
    iget-object v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "omadm/./3GPP_IMS/VOLTE_ENABLED"

    invoke-static {v1, v3, v2, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 589
    .local v1, "newValue":Z
    iget-boolean v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsVLTEnabled:Z

    if-eq v3, v1, :cond_0

    .line 590
    iput-boolean v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsVLTEnabled:Z

    .line 591
    const/4 v0, 0x1

    .line 594
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mContext:Landroid/content/Context;

    const-string v4, "omadm/./3GPP_IMS/EAB_SETTING"

    invoke-static {v3, v4, v2, p1}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 595
    iget-boolean v2, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsEABEnabled:Z

    if-eq v2, v1, :cond_1

    .line 596
    iput-boolean v1, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsEABEnabled:Z

    .line 597
    const/4 v0, 0x1

    .line 600
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->TAG:Ljava/lang/String;

    iget v3, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "updateOmaDmNodes: mIsVLTEnabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsVLTEnabled:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " mIsEABEnabled: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->mIsEABEnabled:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " modified = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 603
    if-eqz v0, :cond_2

    .line 604
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/strategy/VzwUPStrategy;->startServiceBasedOnOmaDmNodes(I)V

    .line 606
    :cond_2
    return-void
.end method
