.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorMeAfrica.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnMeAfr"


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 0
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 51
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 52
    return-void
.end method

.method private isGlsEnabled()Z
    .locals 3

    .line 303
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 305
    .local v0, "isEnableGls":Ljava/lang/Boolean;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mContext:Landroid/content/Context;

    const-string v2, "geolocPushAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 306
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 309
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method


# virtual methods
.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 18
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

    .line 138
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 139
    .local v2, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v3, Ljava/util/HashSet;

    move-object/from16 v4, p1

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 141
    .local v3, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 143
    .local v5, "phoneId":I
    const/4 v6, 0x0

    .line 144
    .local v6, "isEnableVoLTE":Z
    const/4 v7, 0x0

    .line 145
    .local v7, "isEnableVoWIFI":Z
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mContext:Landroid/content/Context;

    const-string v9, "ims"

    invoke-static {v8, v9, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ne v8, v10, :cond_0

    move v8, v10

    goto :goto_0

    :cond_0
    move v8, v9

    .line 147
    .local v8, "isImsEnabled":Z
    :goto_0
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mContext:Landroid/content/Context;

    const-string/jumbo v12, "volte"

    invoke-static {v11, v12, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v11

    if-ne v11, v10, :cond_1

    move v11, v10

    goto :goto_1

    :cond_1
    move v11, v9

    .line 150
    .local v11, "isVolteEnabled":Z
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    const-string v13, "RegiGvnMeAfr"

    if-eqz v12, :cond_2

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v14, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;

    if-ne v12, v14, :cond_2

    .line 151
    const-string/jumbo v12, "persist.sys.ims_test_mode"

    invoke-static {v12, v9}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v12

    if-ne v12, v10, :cond_2

    .line 152
    const-string v9, "by GCF(VZW) IMS_TEST_MODE_PROP - remove all service"

    invoke-static {v13, v5, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 153
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    return-object v9

    .line 157
    :cond_2
    if-nez v8, :cond_3

    .line 158
    const-string v9, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v13, v5, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 159
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v10, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 160
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    return-object v9

    .line 163
    :cond_3
    const-string v12, "mmtel"

    if-eqz v11, :cond_7

    .line 164
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v14

    array-length v15, v14

    :goto_2
    if-ge v9, v15, :cond_6

    aget-object v10, v14, v9

    .line 165
    .local v10, "service":Ljava/lang/String;
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mContext:Landroid/content/Context;

    invoke-static {v4, v10, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    move/from16 v17, v6

    const/4 v6, 0x1

    .end local v6    # "isEnableVoLTE":Z
    .local v17, "isEnableVoLTE":Z
    if-ne v4, v6, :cond_4

    .line 166
    invoke-interface {v2, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 168
    :cond_4
    invoke-virtual {v10, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 169
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 164
    .end local v10    # "service":Ljava/lang/String;
    :cond_5
    :goto_3
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v4, p1

    move/from16 v6, v17

    const/4 v10, 0x1

    goto :goto_2

    .end local v17    # "isEnableVoLTE":Z
    .restart local v6    # "isEnableVoLTE":Z
    :cond_6
    move/from16 v17, v6

    .end local v6    # "isEnableVoLTE":Z
    .restart local v17    # "isEnableVoLTE":Z
    goto :goto_4

    .line 163
    .end local v17    # "isEnableVoLTE":Z
    .restart local v6    # "isEnableVoLTE":Z
    :cond_7
    move/from16 v17, v6

    .line 176
    .end local v6    # "isEnableVoLTE":Z
    .restart local v17    # "isEnableVoLTE":Z
    :goto_4
    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->applyMpsSettings(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v2

    .line 178
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v4

    .line 179
    .local v4, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 180
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v6

    array-length v9, v6

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v9, :cond_a

    aget-object v14, v6, v10

    .line 181
    .local v14, "service":Ljava/lang/String;
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mContext:Landroid/content/Context;

    invoke-static {v15, v14, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v15

    move-object/from16 v16, v4

    const/4 v4, 0x1

    .end local v4    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .local v16, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    if-ne v15, v4, :cond_9

    .line 182
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mContext:Landroid/content/Context;

    invoke-static {v15, v14, v4, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v15

    if-eqz v15, :cond_8

    .line 183
    invoke-interface {v2, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 185
    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "DM disabled : "

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v13, v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 180
    .end local v14    # "service":Ljava/lang/String;
    :cond_9
    :goto_6
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v4, v16

    goto :goto_5

    .end local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v4    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_a
    move-object/from16 v16, v4

    .end local v4    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    goto :goto_7

    .line 179
    .end local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v4    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_b
    move-object/from16 v16, v4

    .line 191
    .end local v4    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :goto_7
    const/16 v4, 0xd

    const/16 v6, 0xb

    if-ne v1, v4, :cond_c

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 192
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v4

    if-ne v4, v6, :cond_c

    .line 193
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 194
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 195
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 196
    return-object v2

    .line 200
    :cond_c
    invoke-static {v5}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v4

    const-string v9, "mmtel-video"

    if-eqz v4, :cond_d

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_d

    .line 201
    const-string v4, "Temp SIM swapped"

    invoke-virtual {v0, v3, v9, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 205
    :cond_d
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v4

    const-string/jumbo v10, "smsip"

    const/16 v13, 0x12

    const/4 v14, 0x1

    if-ne v14, v4, :cond_e

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mContext:Landroid/content/Context;

    .line 206
    invoke-static {v4, v5}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v4

    if-nez v4, :cond_e

    if-ne v1, v13, :cond_e

    .line 208
    const-string v4, "VoWiFi diabled"

    invoke-virtual {v0, v3, v12, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 210
    invoke-virtual {v0, v3, v10, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 212
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v14, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v14}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v14

    invoke-virtual {v4, v14}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 215
    :cond_e
    const-string v4, "gls"

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->isGlsEnabled()Z

    move-result v14

    if-nez v14, :cond_f

    .line 216
    const-string v14, "GLS disabled"

    invoke-virtual {v0, v3, v4, v14}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 219
    :cond_f
    const-string v4, "ec"

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_10

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->isEcEnabled(I)Z

    move-result v14

    if-nez v14, :cond_10

    .line 220
    const-string v14, "EC disabled"

    invoke-virtual {v0, v3, v4, v14}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 223
    :cond_10
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->getVoiceTechType(I)I

    move-result v4

    if-eqz v4, :cond_11

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 224
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v4

    if-eq v4, v13, :cond_11

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 225
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v4

    if-ne v4, v6, :cond_11

    .line 226
    const-string v4, "VoiceTechTypeOff"

    invoke-virtual {v0, v3, v9, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 228
    invoke-virtual {v0, v3, v12, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 230
    invoke-virtual {v0, v3, v10, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 232
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 235
    :cond_11
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_12

    .line 236
    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 239
    :cond_12
    return-object v3
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 4
    .param p1, "rat"    # I

    .line 314
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CELLC_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    .line 315
    return v2

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x12

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 324
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 325
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 326
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 327
    return v2

    .line 329
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 333
    :cond_3
    return v1

    .line 320
    .end local v0    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :cond_4
    :goto_0
    return v2
.end method

.method public isReadyToRegister(I)Z
    .locals 7
    .param p1, "rat"    # I

    .line 244
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 246
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ims"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    const-string v4, "RegiGvnMeAfr"

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 247
    invoke-interface {v1, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 248
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isEpdgHandoverInProgress()Z

    move-result v1

    if-nez v1, :cond_3

    .line 249
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->isSrvccCase()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 250
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SAFARICOM_KENYA:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v5, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ALFA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v5, :cond_0

    goto :goto_0

    .line 254
    :cond_0
    const-string v1, "isReadyToRegister: SRVCC case"

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_1

    .line 251
    :cond_1
    :goto_0
    const-string v1, "isReadyToRegister: Skip deregister SRVCC"

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 252
    return v3

    .line 256
    :cond_2
    const-string v1, "isReadyToRegister: call state is not idle"

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 257
    return v3

    .line 261
    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    const/4 v5, 0x1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 262
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v6, :cond_4

    .line 263
    return v5

    .line 266
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v6, :cond_5

    .line 267
    const-string v1, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 268
    return v3

    .line 269
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v1, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v1, :cond_6

    .line 270
    const-string v1, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 271
    return v3

    .line 274
    :cond_6
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v6

    invoke-interface {v1, v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->allowRoaming()Z

    move-result v1

    if-nez v1, :cond_8

    .line 275
    const/16 v1, 0x12

    if-ne p1, v1, :cond_7

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 276
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v1

    const/16 v6, 0xb

    if-ne v1, v6, :cond_7

    .line 277
    const-string v1, "VoWIFI skip for roaming check"

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_2

    .line 279
    :cond_7
    const-string v1, "isReadyToRegister: roaming is not allowed."

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 280
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 281
    return v3

    .line 286
    :cond_8
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 287
    return v5

    .line 290
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v6, 0x31

    invoke-interface {v1, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 291
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 292
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_a

    .line 293
    const-string v1, "isReadyToRegister: networkModeChangeTimer Running."

    invoke-static {v4, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 294
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_NW_MODE_CHANGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 295
    return v3

    .line 298
    :cond_a
    return v5
.end method

.method public isSrvccCase()Z
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 339
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v1, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_2_G:I

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 341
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

    .line 338
    :goto_0
    return v0
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnMeAfr["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    .line 348
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_1

    .line 349
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    .line 350
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mNumOfPcscfIp:I

    if-lt v0, v2, :cond_0

    .line 351
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    .line 353
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 354
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "call state changed"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_0

    .line 356
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 358
    :goto_0
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 8
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnMeAfr["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mNumOfPcscfIp "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mNumOfPcscfIp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mFailureCounter "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mIsPermanentStopped "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mIsPermanentStopped:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationError : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", fail count : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 63
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 64
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 66
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 67
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    if-eqz v0, :cond_0

    .line 68
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->startAcs(I)V

    .line 70
    :cond_0
    return-void

    .line 75
    .end local v0    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_1
    if-gez p2, :cond_2

    .line 76
    const/4 p2, 0x0

    .line 79
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x0

    const-wide/16 v4, 0x3e8

    if-nez v0, :cond_c

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 80
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_2

    .line 88
    :cond_3
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mFailureCounter:I

    const/4 v6, 0x1

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mFailureCounter:I

    .line 89
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    .line 91
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 92
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    .line 108
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 109
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mNumOfPcscfIp:I

    if-ne v0, v1, :cond_7

    .line 110
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_7

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 112
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->resetPcscfList()V

    goto :goto_1

    .line 115
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: stack crashed."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 119
    return-void

    .line 93
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ETISALAT_UAE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v7, :cond_a

    .line 94
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    sub-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: Ignore 403 error for Etisalat, retry on same PCSCF."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    :cond_7
    :goto_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_8

    .line 123
    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    .line 126
    :cond_8
    if-nez p2, :cond_9

    .line 127
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->getWaitTime()I

    move-result p2

    .line 130
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p2

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegiAt:J

    .line 131
    int-to-long v0, p2

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->startRetryTimer(J)V

    .line 132
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRetryAfter:I

    goto :goto_3

    .line 100
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: Permanently prohibited."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iput-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mIsPermanentStopped:Z

    .line 102
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_b

    .line 103
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_b

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 106
    :cond_b
    return-void

    .line 81
    :cond_c
    :goto_2
    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mFailureCounter:I

    .line 82
    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mCurPcscfIpIdx:I

    .line 83
    const/4 p2, 0x1

    .line 84
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p2

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRegiAt:J

    .line 85
    int-to-long v0, p2

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->startRetryTimer(J)V

    .line 86
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMeAfrica;->mRetryAfter:I

    .line 134
    :goto_3
    return-void
.end method
