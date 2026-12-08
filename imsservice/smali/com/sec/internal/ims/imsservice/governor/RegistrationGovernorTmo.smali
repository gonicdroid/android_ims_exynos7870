.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorTmo.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnTmo"

.field static final WFC_STATUS_OFF:I = 0x2


# instance fields
.field private mAllPcscfFailed:Z

.field protected mHasPendingDeregistration:Z

.field private mMdmnType:Ljava/lang/String;

.field protected mWfcPrefMode:B

.field protected mWfcStatus:B


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 3
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 85
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 66
    const/4 v0, 0x0

    iput-byte v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcPrefMode:B

    .line 67
    iput-byte v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcStatus:B

    .line 72
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mMdmnType:Ljava/lang/String;

    .line 73
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mAllPcscfFailed:Z

    .line 75
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mHasPendingDeregistration:Z

    .line 87
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mMdmnType:Ljava/lang/String;

    .line 90
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->updateEutranValues()V

    .line 91
    return-void
.end method

.method private hasRcsSession()Z
    .locals 2

    .line 535
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    .line 536
    .local v0, "imModule":Lcom/sec/internal/ims/im/ImModule;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->hasEstablishedSession()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private isJanskyEnabled()Z
    .locals 1

    .line 618
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getJanskyAccountManager()Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 619
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getJanskyAccountManager()Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->isNsdsServiceEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 618
    :goto_0
    return v0
.end method


# virtual methods
.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 24
    .param p2, "network"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 262
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 264
    .local v3, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 265
    .local v4, "phoneId":I
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    .line 266
    const-string/jumbo v6, "root/application/*"

    invoke-static {v5, v6, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getConfigData(Landroid/content/Context;Ljava/lang/String;I)Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    move-result-object v5

    .line 267
    .local v5, "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    if-eqz v1, :cond_0

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    .line 268
    :cond_0
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    :goto_0
    nop

    .line 269
    .local v6, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v7, "RegiGvnTmo"

    if-nez v5, :cond_1

    .line 270
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    const-string/jumbo v9, "readConfig: configData is not found"

    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 271
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    return-object v7

    .line 273
    :cond_1
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    const-string v9, "ims"

    invoke-static {v8, v9, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-ne v8, v11, :cond_2

    move v8, v11

    goto :goto_1

    :cond_2
    move v8, v10

    .line 275
    .local v8, "isImsEnabled":Z
    :goto_1
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    const-string/jumbo v13, "volte"

    invoke-static {v12, v13, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v12

    if-ne v12, v11, :cond_3

    move v12, v11

    goto :goto_2

    :cond_3
    move v12, v10

    .line 277
    .local v12, "isVolteEnabled":Z
    :goto_2
    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    const-string/jumbo v14, "rcs"

    invoke-static {v13, v14, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v13

    if-ne v13, v11, :cond_4

    move v13, v11

    goto :goto_3

    :cond_4
    move v13, v10

    .line 279
    .local v13, "isRcsEnabled":Z
    :goto_3
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    const/4 v15, -0x1

    invoke-static {v14, v15, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v14

    if-ne v14, v11, :cond_5

    move v14, v11

    goto :goto_4

    :cond_5
    move v14, v10

    .line 281
    .local v14, "isRcsEnabledByUser":Z
    :goto_4
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    const-string v1, "data_roaming"

    invoke-static {v15, v1, v10}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v11, :cond_6

    move v1, v11

    goto :goto_5

    :cond_6
    move v1, v10

    .line 283
    .local v1, "isDataRoamingOn":Z
    :goto_5
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v15}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v15

    .line 284
    .local v15, "isRoaming":Z
    if-nez v15, :cond_7

    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    invoke-static {v10}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v10

    if-nez v10, :cond_8

    :cond_7
    if-eqz v15, :cond_9

    if-eqz v1, :cond_9

    :cond_8
    move v10, v11

    goto :goto_6

    :cond_9
    const/4 v10, 0x0

    .line 286
    .local v10, "dataAllowed":Z
    :goto_6
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    move/from16 v16, v1

    .end local v1    # "isDataRoamingOn":Z
    .local v16, "isDataRoamingOn":Z
    const-string v1, "defaultmsgappinuse"

    invoke-static {v11, v1, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const/4 v11, 0x1

    if-ne v1, v11, :cond_a

    const/4 v1, 0x1

    goto :goto_7

    :cond_a
    const/4 v1, 0x0

    .line 289
    .local v1, "isDefaultMsgAppInUsed":Z
    :goto_7
    if-nez v8, :cond_b

    .line 290
    const-string v9, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v7, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v9, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v9

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 292
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    return-object v7

    .line 299
    :cond_b
    const/16 v11, 0xd

    if-ne v2, v11, :cond_e

    .line 303
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    move/from16 v17, v8

    .end local v8    # "isImsEnabled":Z
    .local v17, "isImsEnabled":Z
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-interface {v11, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v8

    iget-object v8, v8, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v11, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v8, v11, :cond_c

    .line 304
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v8

    const-string v9, "internet"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 305
    const-string v8, "VoPS Supported. Registration over IMS pdn."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    return-object v7

    .line 314
    :cond_c
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 315
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->hasRcsSession()Z

    move-result v8

    if-nez v8, :cond_d

    .line 316
    const-string v8, "VoPS NOT Supported. Registration over Internet PDN."

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 318
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    return-object v7

    .line 320
    :cond_d
    const-string v8, "VoPS NOT Supported. But, there are rcs sessions"

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 299
    .end local v17    # "isImsEnabled":Z
    .restart local v8    # "isImsEnabled":Z
    :cond_e
    move/from16 v17, v8

    .line 325
    .end local v8    # "isImsEnabled":Z
    .restart local v17    # "isImsEnabled":Z
    :cond_f
    :goto_8
    const/4 v8, -0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v8, "IR94VideoAuth"

    invoke-virtual {v5, v8, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 326
    .local v8, "ir94videoauth":I
    const-string v9, "mmtel-video"

    if-nez v8, :cond_10

    .line 327
    const-string v11, "ir94videoauth disabled"

    invoke-virtual {v0, v6, v9, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 332
    :cond_10
    move/from16 v18, v8

    const/4 v11, -0x1

    .end local v8    # "ir94videoauth":I
    .local v18, "ir94videoauth":I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v11, "ChatAuth"

    invoke-virtual {v5, v11, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_11

    .line 333
    const-string v8, "im"

    const-string v11, "CHAT disabled"

    invoke-virtual {v0, v6, v8, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 336
    :cond_11
    const/4 v8, -0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v8, "ftAuth"

    invoke-virtual {v5, v8, v11}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_12

    .line 337
    const-string v8, "ft"

    const-string v11, "FT disabled"

    invoke-virtual {v0, v6, v8, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 340
    :cond_12
    const-string v8, "ftHTTPCSURI"

    const-string v11, ""

    invoke-virtual {v5, v8, v11}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_13

    .line 341
    const-string v8, "ft_http"

    const-string v11, "FT HTTP disabled"

    invoke-virtual {v0, v6, v8, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 344
    :cond_13
    const/4 v8, -0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string/jumbo v8, "standaloneMsgAuth"

    invoke-virtual {v5, v8, v11}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_14

    .line 345
    const-string/jumbo v8, "slm"

    const-string v11, "SLM disabled"

    invoke-virtual {v0, v6, v8, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 348
    :cond_14
    const/4 v8, -0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v8, "geolocPushAuth"

    invoke-virtual {v5, v8, v11}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_15

    .line 349
    const-string v8, "gls"

    const-string v11, "GEOPUSH disabled"

    invoke-virtual {v0, v6, v8, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 353
    :cond_15
    const-string v8, "by switch + service "

    if-eqz v12, :cond_19

    .line 354
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v11

    move-object/from16 v19, v5

    .end local v5    # "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .local v19, "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    array-length v5, v11

    move/from16 v20, v15

    const/4 v15, 0x0

    .end local v15    # "isRoaming":Z
    .local v20, "isRoaming":Z
    :goto_9
    if-ge v15, v5, :cond_18

    move/from16 v21, v5

    aget-object v5, v11, v15

    .line 355
    .local v5, "service":Ljava/lang/String;
    move-object/from16 v22, v11

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    move/from16 v23, v12

    .end local v12    # "isVolteEnabled":Z
    .local v23, "isVolteEnabled":Z
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v12

    invoke-static {v11, v5, v12}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_16

    .line 356
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v4, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 357
    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 359
    :cond_16
    const-string v11, "mmtel"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_17

    .line 360
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v12, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 354
    .end local v5    # "service":Ljava/lang/String;
    :cond_17
    :goto_a
    add-int/lit8 v15, v15, 0x1

    move/from16 v5, v21

    move-object/from16 v11, v22

    move/from16 v12, v23

    goto :goto_9

    .end local v23    # "isVolteEnabled":Z
    .restart local v12    # "isVolteEnabled":Z
    :cond_18
    move/from16 v23, v12

    .end local v12    # "isVolteEnabled":Z
    .restart local v23    # "isVolteEnabled":Z
    goto :goto_b

    .line 353
    .end local v19    # "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v20    # "isRoaming":Z
    .end local v23    # "isVolteEnabled":Z
    .local v5, "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .restart local v12    # "isVolteEnabled":Z
    .restart local v15    # "isRoaming":Z
    :cond_19
    move-object/from16 v19, v5

    move/from16 v23, v12

    move/from16 v20, v15

    .line 366
    .end local v5    # "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v12    # "isVolteEnabled":Z
    .end local v15    # "isRoaming":Z
    .restart local v19    # "configData":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .restart local v20    # "isRoaming":Z
    .restart local v23    # "isVolteEnabled":Z
    :goto_b
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->isJanskyEnabled()Z

    move-result v5

    if-nez v5, :cond_1a

    .line 367
    const-string v5, "cdpn"

    const-string v11, "Jansky status is off"

    invoke-virtual {v0, v6, v5, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 372
    :cond_1a
    if-nez v10, :cond_1b

    const/16 v5, 0x12

    if-eq v2, v5, :cond_1b

    .line 374
    const-string v5, "MobileData OFF"

    invoke-virtual {v0, v6, v9, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 378
    :cond_1b
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v5

    .line 379
    .local v5, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v11

    if-eqz v11, :cond_22

    if-eqz v13, :cond_22

    .line 380
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    const/4 v15, 0x0

    :goto_c
    if-ge v15, v12, :cond_1d

    aget-object v2, v11, v15

    .line 381
    .local v2, "service":Ljava/lang/String;
    move-object/from16 v21, v5

    .end local v5    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .local v21, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    invoke-static {v5, v2, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    move-object/from16 v22, v6

    const/4 v6, 0x1

    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v22, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-ne v5, v6, :cond_1c

    .line 382
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 383
    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 380
    .end local v2    # "service":Ljava/lang/String;
    :cond_1c
    add-int/lit8 v15, v15, 0x1

    move/from16 v2, p2

    move-object/from16 v5, v21

    move-object/from16 v6, v22

    goto :goto_c

    .line 387
    .end local v21    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v5    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_1d
    move-object/from16 v21, v5

    move-object/from16 v22, v6

    .end local v5    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v21    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 389
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v5

    .line 388
    invoke-static {v2, v4, v5}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getRcsEnabledServiceList(Landroid/content/Context;ILjava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 390
    .local v2, "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move-object/from16 v8, v22

    const/4 v7, 0x0

    .end local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v8, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_d
    if-ge v7, v6, :cond_1f

    aget-object v11, v5, v7

    .line 391
    .local v11, "service":Ljava/lang/String;
    invoke-interface {v2, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1e

    .line 392
    const-string v12, "Disable from ACS."

    invoke-virtual {v0, v8, v11, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v8

    .line 390
    .end local v11    # "service":Ljava/lang/String;
    :cond_1e
    add-int/lit8 v7, v7, 0x1

    goto :goto_d

    .line 397
    :cond_1f
    if-eqz v14, :cond_20

    if-nez v1, :cond_23

    .line 398
    :cond_20
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v5

    if-eqz v5, :cond_21

    .line 399
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_e
    if-ge v7, v6, :cond_23

    aget-object v11, v5, v7

    .line 400
    .restart local v11    # "service":Ljava/lang/String;
    const-string v12, "RCS service off"

    invoke-virtual {v0, v8, v11, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v8

    .line 399
    .end local v11    # "service":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_e

    .line 403
    :cond_21
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getChatServiceList()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_f
    if-ge v7, v6, :cond_23

    aget-object v11, v5, v7

    .line 404
    .restart local v11    # "service":Ljava/lang/String;
    const-string v12, "chatservice off"

    invoke-virtual {v0, v8, v11, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v8

    .line 403
    .end local v11    # "service":Ljava/lang/String;
    add-int/lit8 v7, v7, 0x1

    goto :goto_f

    .line 379
    .end local v2    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v21    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v5    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_22
    move-object/from16 v21, v5

    move-object/from16 v22, v6

    .line 410
    .end local v5    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v21    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v8, v22

    .end local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v8    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_23
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 411
    const-string v2, "Temp SIM swapped."

    invoke-virtual {v0, v8, v9, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v8

    .line 415
    :cond_24
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v2

    if-nez v2, :cond_25

    .line 416
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v2

    array-length v5, v2

    const/4 v6, 0x0

    :goto_10
    if-ge v6, v5, :cond_25

    aget-object v7, v2, v6

    .line 417
    .local v7, "service":Ljava/lang/String;
    const-string v9, "No DualRcs"

    invoke-virtual {v0, v8, v7, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v8

    .line 416
    .end local v7    # "service":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    .line 421
    :cond_25
    const-string v2, "mmtel-call-composer"

    if-eqz v23, :cond_27

    if-eqz v13, :cond_27

    .line 422
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    .line 423
    const-string v6, "composerAuth"

    invoke-static {v6, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    .line 424
    const/4 v11, -0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v9, v6, v11, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v6

    .line 422
    invoke-static {v5, v7, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 425
    .local v5, "val":I
    const/4 v6, 0x2

    if-eq v5, v6, :cond_26

    const/4 v6, 0x3

    if-eq v5, v6, :cond_26

    .line 426
    const-string v6, "MMTEL Composer off from ACS"

    invoke-virtual {v0, v8, v2, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    move-object v8, v2

    .line 428
    .end local v5    # "val":I
    :cond_26
    goto :goto_11

    .line 429
    :cond_27
    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 432
    :goto_11
    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_28

    .line 433
    invoke-interface {v8, v3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 436
    :cond_28
    return-object v8
.end method

.method public getFailureType()I
    .locals 3

    .line 583
    const/16 v0, 0x10

    .line 584
    .local v0, "ret":I
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mAllPcscfFailed:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCsfbSupported(I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 585
    const/16 v0, 0x20

    .line 586
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mAllPcscfFailed:Z

    goto :goto_0

    .line 587
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsPermanentStopped:Z

    if-eqz v1, :cond_1

    .line 588
    const/16 v0, 0x21

    .line 590
    :cond_1
    :goto_0
    return v0
.end method

.method protected getWaitTime(I)I
    .locals 5
    .param p1, "failCount"    # I

    .line 209
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegBaseTime:I

    add-int/lit8 v1, p1, -0x1

    int-to-double v1, v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-int v1, v1

    mul-int/2addr v0, v1

    .line 211
    .local v0, "waitTime":I
    if-gez v0, :cond_0

    .line 212
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMaxTime:I

    return v1

    .line 214
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMaxTime:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    return v1
.end method

.method public isReadyToRegister(I)Z
    .locals 7
    .param p1, "rat"    # I

    .line 486
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 487
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 488
    return v1

    .line 492
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    .line 493
    return v3

    .line 494
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    const-string v2, "RegiGvnTmo"

    if-eqz v0, :cond_3

    .line 495
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v4, "ims"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 496
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->isSrvccCase()Z

    move-result v0

    return v0

    .line 497
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v4, "internet"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 500
    return v3

    .line 502
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_4

    .line 503
    const-string v0, "Task State is UpdateRegistering"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    return v3

    .line 508
    :cond_4
    const/16 v0, 0x12

    if-ne p1, v0, :cond_5

    iget-byte v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcStatus:B

    const/4 v5, 0x2

    if-ne v4, v5, :cond_5

    .line 509
    const-string v0, "Rat is IWLAN but WFC switch is OFF."

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 511
    return v3

    .line 517
    :cond_5
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->hasRcsSession()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 518
    const/4 v4, 0x0

    .line 519
    .local v4, "isVopsUpdated":Z
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v5

    .line 520
    .local v5, "event":Lcom/sec/internal/ims/net/NetworkEvent;
    if-eqz v5, :cond_6

    .line 521
    iget-boolean v4, v5, Lcom/sec/internal/ims/net/NetworkEvent;->isVopsUpdated:Z

    .line 523
    :cond_6
    const/16 v6, 0xd

    if-ne p1, v6, :cond_7

    if-eqz v4, :cond_8

    :cond_7
    if-ne p1, v0, :cond_9

    .line 525
    :cond_8
    const-string v0, "RCS session is active"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_RCS_SESSION:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 527
    return v3

    .line 531
    .end local v4    # "isVopsUpdated":Z
    .end local v5    # "event":Lcom/sec/internal/ims/net/NetworkEvent;
    :cond_9
    return v1
.end method

.method public isSrvccCase()Z
    .locals 2

    .line 625
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 626
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v1, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_2_G:I

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 628
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v1, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_3_G:I

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 625
    :goto_0
    return v0
.end method

.method public isThrottled()Z
    .locals 6

    .line 541
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsPermanentStopped:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 542
    return v1

    .line 545
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    const/4 v2, 0x2

    if-le v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 546
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v2, 0x12

    if-ne v0, v2, :cond_1

    .line 547
    return v1

    .line 550
    :cond_1
    iget-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegiAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 2
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCallStatus: event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnTmo"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_0

    .line 474
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mHasPendingDeregistration:Z

    if-eqz v0, :cond_0

    .line 475
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeCurrentPcscfAndInitialRegister(Z)V

    .line 476
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mHasPendingDeregistration:Z

    .line 480
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 481
    return-void
.end method

.method public onContactActivated()V
    .locals 2

    .line 576
    const-string v0, "RegiGvnTmo"

    const-string v1, "ContactActivated. Reset SRMR2 failure counter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mSubscribeForbiddenCounter:I

    .line 578
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    .line 579
    return-void
.end method

.method public onPublishError(Lcom/sec/ims/util/SipError;)V
    .locals 2
    .param p1, "error"    # Lcom/sec/ims/util/SipError;

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPublishError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnTmo"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 203
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v1, "Publish Error. ReRegister.."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 204
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 206
    :cond_0
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 7
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mCurPcscfIpIdx "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mIsPermanentStopped "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnTmo"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", fail count : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 125
    if-gez p2, :cond_0

    .line 126
    const/4 p2, 0x0

    .line 129
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_a

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 130
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 131
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 137
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 138
    const-string v0, "onRegistrationError: stack crashed."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v3, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 140
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 141
    return-void

    .line 143
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->MISSING_P_ASSOCIATED_URI:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v4, 0x3e8

    if-eqz v0, :cond_3

    .line 145
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v3, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    goto :goto_0

    .line 146
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->EMPTY_PCSCF:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 148
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    .line 150
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->getWaitTime()I

    move-result p2

    .line 151
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p2

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegiAt:J

    .line 152
    int-to-long v0, p2

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->startRetryTimer(J)V

    .line 153
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRetryAfter:I

    .line 154
    return-void

    .line 156
    :cond_4
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    .line 157
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mCurPcscfIpIdx:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mCurPcscfIpIdx:I

    .line 162
    if-nez p2, :cond_5

    .line 163
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->getWaitTime()I

    move-result p2

    .line 167
    :cond_5
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mCurPcscfIpIdx:I

    iget v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mNumOfPcscfIp:I

    if-lt v0, v6, :cond_6

    .line 168
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mCurPcscfIpIdx:I

    .line 169
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mAllPcscfFailed:Z

    .line 172
    :cond_6
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mCurPcscfIpIdx:I

    if-nez v0, :cond_8

    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 179
    const-string v0, "onRegistrationError: Permanently prohibited."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsPermanentStopped:Z

    .line 181
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_7

    .line 182
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 183
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->resetPcscfList()V

    .line 185
    :cond_7
    return-void

    .line 188
    :cond_8
    if-lez p2, :cond_9

    .line 189
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p2

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegiAt:J

    .line 190
    int-to-long v0, p2

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->startRetryTimer(J)V

    goto :goto_1

    .line 193
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 196
    :goto_1
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRetryAfter:I

    .line 197
    return-void

    .line 132
    :cond_a
    :goto_2
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    .line 133
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegiAt:J

    .line 134
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mCurPcscfIpIdx:I

    .line 135
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 136
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 5
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSipError: service="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnTmo"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mNumOfPcscfIp:I

    const/4 v2, 0x1

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsValid:Z

    .line 444
    const-string v0, "mmtel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 445
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->PROXY_AUTHENTICATION_REQUIRED:Lcom/sec/ims/util/SipError;

    .line 446
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 450
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 451
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v0

    const-string v3, "TCP Connection Error"

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 453
    :cond_2
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mHasVoLteCall:Z

    if-eqz v0, :cond_3

    .line 454
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string/jumbo v3, "onSipError: postpone deregi till call end"

    invoke-static {v1, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 455
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mHasPendingDeregistration:Z

    goto :goto_2

    .line 457
    :cond_3
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->removeCurrentPcscfAndInitialRegister(Z)V

    goto :goto_2

    .line 447
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x2b

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 448
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsValid:Z

    const-string v4, "SIP ERROR[MMTEL] : INVITE_TIMEOUT, Deregister.."

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_2

    .line 460
    :cond_5
    const-string v0, "im"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "ft"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 461
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 462
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v1, "SIP ERROR[IM] : FORBIDDEN, Reregister.."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setReason(Ljava/lang/String;)V

    .line 463
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 466
    :cond_7
    :goto_2
    return-object p2
.end method

.method public onSubscribeError(ILcom/sec/ims/util/SipError;)V
    .locals 10
    .param p1, "event"    # I
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSubscribeError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnTmo"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    if-nez p1, :cond_3

    .line 222
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 223
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    .line 224
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mSubscribeForbiddenCounter:I

    .line 225
    return-void

    .line 227
    :cond_0
    const/4 v0, 0x1

    .line 228
    .local v0, "keeppdn":Z
    sget-object v2, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v2, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 229
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v2

    const/16 v4, 0x12

    if-ne v2, v4, :cond_1

    .line 230
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    .line 231
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    const/4 v2, 0x2

    if-le v1, v2, :cond_2

    .line 232
    const/4 v0, 0x0

    goto :goto_0

    .line 235
    :cond_1
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    .line 236
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mSubscribeForbiddenCounter:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mSubscribeForbiddenCounter:I

    .line 238
    :cond_2
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mSubscribeForbiddenCounter:I

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->getWaitTime(I)I

    move-result v1

    .line 239
    .local v1, "retryAfter":I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    int-to-long v6, v1

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegiAt:J

    .line 240
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRetryAfter:I

    .line 241
    int-to-long v4, v1

    mul-long/2addr v4, v8

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->startRetryTimer(J)V

    .line 242
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v4, 0x2c

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 243
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v5, "Subscribe Error. Deregister.."

    invoke-interface {v2, v4, v3, v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 245
    .end local v0    # "keeppdn":Z
    .end local v1    # "retryAfter":I
    :cond_3
    return-void
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 5
    .param p1, "callState"    # I

    .line 250
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onTelephonyCallStatusChanged(I)V

    .line 252
    if-nez p1, :cond_0

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 254
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 255
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "Call status changed. Deregister.."

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 258
    :cond_0
    return-void
.end method

.method public onVolteSettingChanged()V
    .locals 0

    .line 113
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->updateEutranValues()V

    .line 114
    return-void
.end method

.method public onWfcProfileChanged([B)V
    .locals 3
    .param p1, "data"    # [B

    .line 95
    const/4 v0, 0x4

    aget-byte v0, p1, v0

    iput-byte v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcPrefMode:B

    .line 96
    const/4 v0, 0x5

    aget-byte v0, p1, v0

    iput-byte v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcStatus:B

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[WFC] PrefMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcPrefMode:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Status = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcStatus:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnTmo"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-byte v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWfcStatus:B

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 99
    const-string v0, "WFC switch has turned off. Release throttle."

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->releaseThrottle(I)V

    .line 102
    :cond_0
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 3
    .param p1, "releaseCase"    # I

    .line 556
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 558
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsPermanentStopped:Z

    .line 559
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mAllPcscfFailed:Z

    .line 560
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mFailureCounter:I

    .line 561
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mRegiAt:J

    .line 562
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->stopRetryTimer()V

    .line 563
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mSubscribeForbiddenCounter:I

    goto :goto_0

    .line 564
    :cond_0
    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 566
    :cond_1
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mWFCSubscribeForbiddenCounter:I

    .line 569
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mIsPermanentStopped:Z

    if-nez v0, :cond_3

    .line 570
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseThrottle: case by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnTmo"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    :cond_3
    return-void
.end method

.method public updateEutranValues()V
    .locals 5

    .line 594
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v1, "mmtel"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 596
    return-void

    .line 599
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->getVoiceTechType()I

    move-result v0

    .line 600
    .local v0, "voiceTech":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateEutranValues : voiceTech : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnTmo"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 603
    .local v1, "eutranValue":Landroid/content/ContentValues;
    const-string/jumbo v2, "voice_domain_pref_eutran"

    if-nez v0, :cond_1

    .line 605
    const/4 v3, 0x3

    .line 606
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 605
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 609
    :cond_1
    const/4 v3, 0x2

    .line 610
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 609
    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 613
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorTmo;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v1, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 615
    return-void
.end method
