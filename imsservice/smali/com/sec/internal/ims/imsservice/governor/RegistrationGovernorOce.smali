.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorOce.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnOce"


# instance fields
.field private mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 1
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 53
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 54
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 55
    return-void
.end method

.method private countryInfoLoaded()Ljava/lang/String;
    .locals 3

    .line 435
    const-string v0, ""

    .line 437
    .local v0, "countryCode":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    if-eqz v1, :cond_0

    .line 438
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 439
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v1

    iget-object v0, v1, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    .line 442
    :cond_0
    return-object v0
.end method


# virtual methods
.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 17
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

    .line 257
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 258
    .local v2, "phoneId":I
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 259
    .local v3, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/HashSet;

    move-object/from16 v5, p1

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 261
    .local v4, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    const-string v7, "ims"

    invoke-static {v6, v7, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v6, v8, :cond_0

    move v6, v8

    goto :goto_0

    :cond_0
    move v6, v7

    .line 263
    .local v6, "isImsEnabled":Z
    :goto_0
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    const-string/jumbo v10, "volte"

    invoke-static {v9, v10, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v8, :cond_1

    move v9, v8

    goto :goto_1

    :cond_1
    move v9, v7

    .line 266
    .local v9, "isVoLteEnabled":Z
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    const-string v11, "RegiGvnOce"

    if-eqz v10, :cond_2

    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v10, v12, :cond_2

    .line 267
    const-string/jumbo v10, "persist.sys.ims_test_mode"

    invoke-static {v10, v7}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v8, :cond_2

    .line 268
    const-string v7, "by GCF(VZW) IMS_TEST_MODE_PROP - remove all service"

    invoke-static {v11, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 269
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    return-object v7

    .line 273
    :cond_2
    if-nez v6, :cond_3

    .line 274
    const-string v7, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v11, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 275
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 276
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    return-object v7

    .line 279
    :cond_3
    const-string v10, "mmtel"

    if-eqz v9, :cond_6

    .line 280
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    move v14, v7

    :goto_2
    if-ge v14, v13, :cond_6

    aget-object v15, v12, v14

    .line 281
    .local v15, "service":Ljava/lang/String;
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    invoke-static {v7, v15, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v8, :cond_4

    .line 282
    invoke-interface {v3, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 284
    :cond_4
    invoke-virtual {v15, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 285
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v16, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 280
    .end local v15    # "service":Ljava/lang/String;
    :cond_5
    :goto_3
    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    goto :goto_2

    .line 292
    :cond_6
    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->applyMpsSettings(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v3

    .line 294
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    invoke-static {v7}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v7

    const/16 v8, 0x12

    if-nez v7, :cond_8

    if-eq v1, v8, :cond_8

    .line 296
    const-string v7, "Mobile off!"

    invoke-static {v11, v2, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 297
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v7

    array-length v12, v7

    move-object v13, v4

    const/4 v4, 0x0

    .end local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v13, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_4
    if-ge v4, v12, :cond_9

    aget-object v14, v7, v4

    .line 298
    .local v14, "service":Ljava/lang/String;
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    invoke-static {v15, v14, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v15

    const/4 v8, 0x1

    if-ne v15, v8, :cond_7

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    .line 299
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v15, v14, v5, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 300
    const-string v5, "MobileOff"

    invoke-virtual {v0, v13, v14, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v13

    .line 297
    .end local v14    # "service":Ljava/lang/String;
    :cond_7
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, p1

    const/16 v8, 0x12

    goto :goto_4

    .line 305
    .end local v13    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_8
    move-object v13, v4

    .end local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v13    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_9
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v4

    .line 306
    .local v4, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 307
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v5

    array-length v7, v5

    const/4 v8, 0x0

    :goto_5
    if-ge v8, v7, :cond_c

    aget-object v12, v5, v8

    .line 308
    .local v12, "service":Ljava/lang/String;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    invoke-static {v14, v12, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_b

    .line 309
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    invoke-static {v14, v12, v15, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v14

    if-eqz v14, :cond_a

    .line 310
    invoke-interface {v3, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 312
    :cond_a
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "DM disabled : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v11, v2, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 307
    .end local v12    # "service":Ljava/lang/String;
    :cond_b
    :goto_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 318
    :cond_c
    const/16 v5, 0xd

    const/16 v7, 0xb

    if-ne v1, v5, :cond_d

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 319
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v5

    if-ne v5, v7, :cond_d

    .line 320
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 321
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 322
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 323
    return-object v3

    .line 327
    :cond_d
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    const-string v11, "mmtel-video"

    if-eq v5, v8, :cond_e

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v8, :cond_f

    :cond_e
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->isVideoCallEnabled()Z

    move-result v5

    if-nez v5, :cond_f

    .line 328
    const-string v5, "TELSTRA/VODAFONE VideoCall disabled"

    invoke-virtual {v0, v13, v11, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v13

    .line 332
    :cond_f
    invoke-static {v2}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_10

    .line 333
    const-string v5, "Temp SIM swapped."

    invoke-virtual {v0, v13, v11, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v13

    .line 337
    :cond_10
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->getVoiceTechType()I

    move-result v5

    if-eqz v5, :cond_11

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 338
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v5

    const/16 v8, 0x12

    if-eq v5, v8, :cond_11

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 339
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v5

    if-ne v5, v7, :cond_11

    .line 340
    const-string v5, "USER SETTINGS OFF"

    invoke-virtual {v0, v13, v11, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v7

    .line 342
    .end local v13    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v7, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {v0, v7, v10, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v7

    .line 344
    const-string/jumbo v8, "smsip"

    invoke-virtual {v0, v7, v8, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v13

    .line 346
    .end local v7    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v13    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 349
    :cond_11
    invoke-interface {v13}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_12

    .line 350
    invoke-interface {v13, v3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 353
    :cond_12
    return-object v13
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 4
    .param p1, "rat"    # I

    .line 233
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    .line 234
    return v2

    .line 237
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    if-nez v0, :cond_1

    .line 238
    return v2

    .line 241
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 242
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 243
    return v2

    .line 244
    :cond_2
    const/16 v0, 0xd

    if-ne p1, v0, :cond_3

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnOce["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CountryCode will not used at LTE Rat"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    return v2

    .line 248
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 252
    :cond_4
    return v1
.end method

.method public isReadyToRegister(I)Z
    .locals 9
    .param p1, "rat"    # I

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 135
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 136
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v3, :cond_0

    .line 137
    return v2

    .line 140
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v4, 0x0

    const-string v5, "RegiGvnOce"

    if-ne v1, v3, :cond_1

    .line 141
    const-string v1, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 142
    return v4

    .line 143
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v1, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v1, :cond_2

    .line 144
    const-string v1, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 145
    return v4

    .line 148
    :cond_2
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 149
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimLoaded()Z

    move-result v3

    if-nez v3, :cond_3

    .line 150
    const-string v2, "isReadyToRegister: Sim hasn\'t loaded yet"

    invoke-static {v5, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 151
    return v4

    .line 154
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v6

    invoke-interface {v3, v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v3

    const/16 v6, 0xb

    const/16 v7, 0x12

    if-eqz v3, :cond_5

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->allowRoaming()Z

    move-result v3

    if-nez v3, :cond_5

    .line 155
    if-ne p1, v7, :cond_4

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 156
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v3

    if-ne v3, v6, :cond_4

    .line 157
    const-string v3, "VoWIFI skip for roaming check"

    invoke-static {v5, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 159
    :cond_4
    const-string v2, "isReadyToRegister: roaming is not allowed."

    invoke-static {v5, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 160
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 161
    return v4

    .line 166
    :cond_5
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 167
    return v2

    .line 170
    :cond_6
    const/16 v3, 0xd

    if-eq p1, v3, :cond_8

    if-eq p1, v7, :cond_8

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 172
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v3

    if-ne v3, v6, :cond_8

    .line 173
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NEWZEALAND:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v6, :cond_8

    .line 174
    const-string v2, "isReadyToRegister: Not LTE area"

    invoke-static {v5, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 175
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->DATA_RAT_IS_NOT_LTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 176
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegistrationRat(I)V

    .line 177
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 178
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sec/ims/ImsRegistration;->setCurrentRat(I)V

    .line 180
    :cond_7
    return v4

    .line 184
    :cond_8
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v3

    const-string v6, "ims"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 185
    invoke-interface {v3, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 186
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isEpdgHandoverInProgress()Z

    move-result v3

    if-nez v3, :cond_b

    .line 187
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->isSrvccCase()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 188
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NEWZEALAND:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v8, :cond_9

    .line 189
    const-string v2, "isReadyToRegister: Skip deregister SRVCC"

    invoke-static {v5, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 190
    return v4

    .line 192
    :cond_9
    const-string v3, "isReadyToRegister: SRVCC case"

    invoke-static {v5, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 194
    :cond_a
    const-string v2, "isReadyToRegister: call state is not idle"

    invoke-static {v5, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 195
    return v4

    .line 199
    :cond_b
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v3, v8, :cond_c

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v8, :cond_e

    :cond_c
    if-ne p1, v7, :cond_e

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 200
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 205
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getWifiStatus(Landroid/content/Context;I)I

    move-result v3

    .line 206
    .local v3, "wifion":I
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mContext:Landroid/content/Context;

    invoke-static {v7, v0}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v7

    .line 207
    .local v7, "vowifi_enable":Z
    if-eqz v3, :cond_d

    if-nez v7, :cond_e

    .line 208
    :cond_d
    const-string v2, "VoWiFi menu is not enabled or WIFI is not enabled"

    invoke-static {v5, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 209
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 210
    return v4

    .line 214
    .end local v3    # "wifion":I
    .end local v7    # "vowifi_enable":Z
    :cond_e
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v7, 0x31

    invoke-interface {v3, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 215
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 216
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v3, v6, :cond_f

    .line 217
    const-string v2, "isReadyToRegister: networkModeChangeTimer Running."

    invoke-static {v5, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 218
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_NW_MODE_CHANGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 219
    return v4

    .line 222
    :cond_f
    return v2
.end method

.method public isSrvccCase()Z
    .locals 2

    .line 448
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 449
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v1, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_2_G:I

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 451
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

    .line 448
    :goto_0
    return v0
.end method

.method public isThrottled()Z
    .locals 6

    .line 59
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentStopped:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 60
    return v1

    .line 62
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentPdnFailed:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xb

    if-ne v0, v2, :cond_1

    .line 63
    return v1

    .line 66
    :cond_1
    iget-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegiAt:J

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
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 457
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnOce["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCallStatus: event="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_1

    .line 459
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    .line 460
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mNumOfPcscfIp:I

    if-lt v0, v2, :cond_0

    .line 461
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    .line 463
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 464
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "call state changed"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_0

    .line 466
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 468
    :goto_0
    return-void
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 4
    .param p1, "reason"    # Ljava/lang/String;

    .line 106
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DSDS_SI_DDS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "]"

    const-string v2, "RegiGvnOce["

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 107
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    if-eq v0, v3, :cond_0

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPdnRequestFailed, SIM slot is not DDS slot"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    return-void

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v3, 0xb

    if-eq v0, v3, :cond_1

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPdnRequestFailed, not IMS PDN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    return-void

    .line 117
    :cond_1
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 118
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->getPdnFailureReasons()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->isMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentPdnFailed:Z

    .line 122
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mNonVoLTESimByPdnFail:Z

    .line 124
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_2

    .line 125
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-static {v1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->setUtForceDisable(IZ)V

    .line 129
    :cond_2
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 7
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnOce["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationError: state "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " error "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " retryAfter "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mCurPcscfIpIdx "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mNumOfPcscfIp "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mNumOfPcscfIp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mFailureCounter "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mIsPermanentStopped "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentStopped:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationError : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", fail count : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 365
    if-gez p2, :cond_0

    .line 366
    const/4 p2, 0x0

    .line 369
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    if-nez v0, :cond_a

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 370
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 371
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 383
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mFailureCounter:I

    const/4 v6, 0x1

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mFailureCounter:I

    .line 384
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    .line 386
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: Permanently prohibited."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    iput-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentStopped:Z

    .line 390
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_2

    .line 391
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0, v6}, Lcom/sec/internal/ims/config/ImsUtil;->setUtForceDisable(IZ)V

    .line 394
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 395
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_3

    .line 396
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->countryInfoLoaded()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AU"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 398
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const v2, 0xdbba0

    invoke-virtual {v0, v1, v5, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZI)Z

    .line 401
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_4

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_4

    .line 402
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 403
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->resetPcscfList()V

    .line 405
    :cond_4
    return-void

    .line 406
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 407
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mNumOfPcscfIp:I

    if-ne v0, v1, :cond_7

    .line 408
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_7

    .line 409
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 410
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->resetPcscfList()V

    goto :goto_0

    .line 413
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: stack crashed."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 416
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 417
    return-void

    .line 420
    :cond_7
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_8

    .line 421
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    .line 424
    :cond_8
    if-nez p2, :cond_9

    .line 425
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->getWaitTime()I

    move-result p2

    .line 428
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegiAt:J

    .line 429
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->startRetryTimer(J)V

    .line 430
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRetryAfter:I

    goto :goto_3

    .line 372
    :cond_a
    :goto_1
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mFailureCounter:I

    .line 373
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurPcscfIpIdx:I

    .line 374
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 375
    const/16 p2, 0x80

    goto :goto_2

    .line 377
    :cond_b
    const/4 p2, 0x1

    .line 379
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegiAt:J

    .line 380
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->startRetryTimer(J)V

    .line 381
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRetryAfter:I

    .line 432
    :goto_3
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 4
    .param p1, "releaseCase"    # I

    .line 76
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 77
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 78
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v2, 0x17

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 79
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "flight mode enabled"

    invoke-interface {v1, v2, v0, v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 81
    :cond_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentStopped:Z

    goto :goto_0

    .line 82
    :cond_1
    const/4 v1, 0x4

    if-ne p1, v1, :cond_2

    .line 83
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentStopped:Z

    .line 84
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentPdnFailed:Z

    .line 85
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurImpu:I

    .line 86
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mNonVoLTESimByPdnFail:Z

    goto :goto_0

    .line 87
    :cond_2
    const/4 v1, 0x6

    if-ne p1, v1, :cond_3

    .line 88
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentStopped:Z

    .line 89
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentPdnFailed:Z

    .line 90
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mCurImpu:I

    .line 91
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mNonVoLTESimByPdnFail:Z

    .line 94
    :cond_3
    :goto_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentStopped:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mIsPermanentPdnFailed:Z

    if-nez v1, :cond_5

    .line 95
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegiGvnOce["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "releaseThrottle: case by "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_5

    .line 97
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorOce;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-static {v1, v0}, Lcom/sec/internal/ims/config/ImsUtil;->setUtForceDisable(IZ)V

    .line 100
    :cond_5
    return-void
.end method
