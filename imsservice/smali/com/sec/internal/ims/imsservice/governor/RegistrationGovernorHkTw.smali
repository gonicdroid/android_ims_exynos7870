.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorHkTw.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnHkTw"


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 0
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 55
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 56
    return-void
.end method


# virtual methods
.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 16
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

    .line 60
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 61
    .local v1, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/HashSet;

    move-object/from16 v3, p1

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 62
    .local v2, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 63
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 62
    const-string v6, "ims"

    invoke-static {v4, v6, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v6, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v5

    .line 64
    .local v4, "isImsEnabled":Z
    :goto_0
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 65
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    .line 64
    const-string/jumbo v9, "volte"

    invoke-static {v7, v9, v8}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v6, :cond_1

    move v7, v6

    goto :goto_1

    :cond_1
    move v7, v5

    .line 67
    .local v7, "isVolteEnabled":Z
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    const-string v9, "RegiGvnHkTw"

    if-eqz v8, :cond_2

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v10, :cond_2

    .line 68
    const-string/jumbo v8, "persist.sys.ims_test_mode"

    invoke-static {v8, v5}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v8

    if-ne v8, v6, :cond_2

    .line 69
    const-string v5, "by GCF(VZW) IMS_TEST_MODE_PROP - remove all service"

    invoke-static {v9, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    return-object v5

    .line 74
    :cond_2
    if-nez v4, :cond_3

    .line 75
    const-string v5, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v9, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 77
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    return-object v5

    .line 80
    :cond_3
    const-string v8, "DM disabled : "

    if-eqz v7, :cond_6

    .line 81
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v10

    array-length v11, v10

    move v12, v5

    :goto_2
    if-ge v12, v11, :cond_6

    aget-object v13, v10, v12

    .line 82
    .local v13, "service":Ljava/lang/String;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v14

    if-ne v14, v6, :cond_5

    .line 83
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v6, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 84
    invoke-interface {v1, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 86
    :cond_4
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v9, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    const-string v14, "mmtel"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 88
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v15, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v15

    invoke-virtual {v14, v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 81
    .end local v13    # "service":Ljava/lang/String;
    :cond_5
    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 95
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v10

    .line 96
    .local v10, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v11

    if-eqz v11, :cond_9

    .line 97
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    :goto_4
    if-ge v5, v12, :cond_9

    aget-object v13, v11, v5

    .line 98
    .restart local v13    # "service":Ljava/lang/String;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v14

    if-ne v14, v6, :cond_8

    .line 99
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v6, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 100
    invoke-interface {v1, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 102
    :cond_7
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v9, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    .end local v13    # "service":Ljava/lang/String;
    :cond_8
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 108
    :cond_9
    const/16 v5, 0xd

    move/from16 v6, p2

    if-ne v6, v5, :cond_a

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 109
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v5

    const/16 v8, 0xb

    if-ne v5, v8, :cond_a

    .line 110
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 111
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 112
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 113
    return-object v1

    .line 117
    :cond_a
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-nez v5, :cond_b

    .line 118
    const-string v5, "mmtel-video"

    const-string v8, "Temp SIM swapped."

    invoke-virtual {v0, v2, v5, v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 122
    :cond_b
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_c

    .line 123
    invoke-interface {v2, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 127
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->getVoiceTechType()I

    move-result v5

    if-eqz v5, :cond_d

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 128
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v5

    const/16 v8, 0x12

    if-eq v5, v8, :cond_d

    .line 129
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Volte : OFF, RAT : "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 131
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    return-object v5

    .line 134
    :cond_d
    return-object v2
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 4
    .param p1, "rat"    # I

    .line 204
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    const/16 v0, 0x12

    if-ne p1, v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 206
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isEpdgConnected:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 212
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 217
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 218
    return v1

    .line 220
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 224
    :cond_2
    return v2

    .line 207
    .end local v0    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :cond_3
    :goto_0
    return v1
.end method

.method public isReadyToRegister(I)Z
    .locals 6
    .param p1, "rat"    # I

    .line 139
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 140
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 141
    return v1

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnHkTw"

    if-ne v0, v2, :cond_1

    .line 145
    const-string v0, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    return v3

    .line 147
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_2

    .line 148
    const-string v0, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    return v3

    .line 152
    :cond_2
    if-nez p1, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 153
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xb

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 154
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v2, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_2_G:I

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 156
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v2, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_3_G:I

    if-eq v0, v2, :cond_3

    .line 158
    const-string v0, "isReadyToRegister: W2L NW unknow moment "

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    return v3

    .line 162
    :cond_3
    const/16 v0, 0x12

    if-eq p1, v0, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 163
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v5

    invoke-interface {v2, v5}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 164
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->allowRoaming()Z

    move-result v2

    if-nez v2, :cond_4

    .line 165
    const-string v0, "isReadyToRegister: roaming is not allowed."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 167
    return v3

    .line 171
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 172
    return v1

    .line 175
    :cond_5
    if-eq p1, v0, :cond_6

    .line 176
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->getVoiceTechType()I

    move-result v2

    if-eqz v2, :cond_6

    .line 177
    const-string v2, "isReadyToRegister: volte disabled"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->resetNotifiedImsNotAvailable()V

    .line 181
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v2, v5, :cond_7

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 182
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v2, v5, :cond_9

    :cond_7
    if-ne p1, v0, :cond_9

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 184
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ims"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    invoke-static {v0, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getWifiStatus(Landroid/content/Context;I)I

    move-result v0

    .line 190
    .local v0, "wifion":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v2, v5}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v2

    .line 191
    .local v2, "vowifi_enable":Z
    if-eqz v0, :cond_8

    if-nez v2, :cond_9

    .line 192
    :cond_8
    const-string v1, "VoWiFi menu is not enabled or WIFI is not enabled"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 194
    return v3

    .line 197
    .end local v0    # "wifion":I
    .end local v2    # "vowifi_enable":Z
    :cond_9
    return v1
.end method

.method public isThrottled()Z
    .locals 6

    .line 252
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentStopped:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentPdnFailed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xb

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 256
    :cond_0
    iget-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mRegiAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 253
    :cond_2
    :goto_1
    return v1
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 4
    .param p1, "reason"    # Ljava/lang/String;

    .line 263
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DSDS_SI_DDS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "RegiGvnHkTw"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 264
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v2

    if-eq v0, v2, :cond_0

    .line 265
    const-string v0, "onPdnRequestFailed, SIM slot is not DDS slot"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    return-void

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xb

    if-eq v0, v2, :cond_1

    .line 270
    const-string v0, "onPdnRequestFailed, not IMS PDN"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    return-void

    .line 273
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    const/16 v3, 0xd

    if-eq v0, v3, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 274
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 275
    const-string v0, "onPdnRequestFailed ignore in non LTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    return-void

    .line 278
    :cond_2
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 280
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->getPdnFailureReasons()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->isMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 281
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentPdnFailed:Z

    .line 282
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 283
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 284
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mNonVoLTESimByPdnFail:Z

    .line 286
    :cond_3
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 2
    .param p1, "releaseCase"    # I

    .line 232
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 233
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentStopped:Z

    goto :goto_0

    .line 234
    :cond_0
    const/4 v1, 0x4

    if-ne p1, v1, :cond_1

    .line 235
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentStopped:Z

    .line 236
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentPdnFailed:Z

    .line 237
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mCurImpu:I

    .line 238
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mNonVoLTESimByPdnFail:Z

    goto :goto_0

    .line 239
    :cond_1
    const/4 v1, 0x6

    if-ne p1, v1, :cond_2

    .line 240
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentStopped:Z

    .line 241
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentPdnFailed:Z

    .line 242
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mNonVoLTESimByPdnFail:Z

    .line 245
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentStopped:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorHkTw;->mIsPermanentPdnFailed:Z

    if-nez v0, :cond_4

    .line 246
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseThrottle: case by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnHkTw"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    :cond_4
    return-void
.end method
