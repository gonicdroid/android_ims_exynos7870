.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorAtt.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnAtt"


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 0
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 60
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 61
    return-void
.end method


# virtual methods
.method public allowRoaming()Z
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isAllowedOnRoaming()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->getVoiceTechType()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 351
    :goto_0
    return v0
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 26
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

    .line 154
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 155
    .local v2, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 157
    .local v3, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 159
    .local v4, "phoneId":I
    if-eqz v1, :cond_0

    .line 160
    invoke-interface {v3, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 162
    :cond_0
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    const-string v6, "ims"

    invoke-static {v5, v6, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    const/4 v7, 0x1

    if-ne v5, v7, :cond_1

    move v5, v7

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 164
    .local v5, "isImsEnabled":Z
    :goto_0
    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    const-string/jumbo v9, "volte"

    invoke-static {v8, v9, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v8

    if-ne v8, v7, :cond_2

    move v8, v7

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    .line 166
    .local v8, "isVoLteEnabled":Z
    :goto_1
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    const-string/jumbo v10, "rcs"

    invoke-static {v9, v10, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v7, :cond_3

    move v9, v7

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    .line 168
    .local v9, "isRcsEnabled":Z
    :goto_2
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    const/4 v11, -0x1

    invoke-static {v10, v11, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v10

    if-ne v10, v7, :cond_4

    move v10, v7

    goto :goto_3

    :cond_4
    const/4 v10, 0x0

    .line 171
    .local v10, "isRcsEnabledByUser":Z
    :goto_3
    const-string v12, "RegiGvnAtt"

    if-nez v5, :cond_5

    .line 172
    const-string v6, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v12, v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 173
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 174
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    return-object v6

    .line 178
    :cond_5
    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v13}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v13

    .line 179
    .local v13, "isRoaming":Z
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    invoke-static {v14}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v14

    .line 180
    .local v14, "isMobileDataOn":Z
    sget-object v15, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    sget v7, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING_UNKNOWN:I

    invoke-virtual {v15, v6, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v6

    sget v7, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->ROAMING_DATA_ENABLED:I

    if-ne v6, v7, :cond_6

    const/4 v6, 0x1

    goto :goto_4

    :cond_6
    const/4 v6, 0x0

    .line 183
    .local v6, "isDataRoamingOn":Z
    :goto_4
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 184
    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    .line 183
    invoke-static {v7, v11, v15}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v7

    if-nez v7, :cond_7

    const/4 v7, 0x1

    goto :goto_5

    :cond_7
    const/4 v7, 0x0

    .line 185
    .local v7, "isEnhancedDataOn":Z
    :goto_5
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 186
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    .line 185
    const/4 v1, -0x1

    invoke-static {v15, v1, v11}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVideoCallType(Landroid/content/Context;II)I

    move-result v11

    if-nez v11, :cond_8

    const/4 v1, 0x1

    goto :goto_6

    :cond_8
    const/4 v1, 0x0

    .line 188
    .local v1, "isVideoSettingsOn":Z
    :goto_6
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v11

    .line 190
    .local v11, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v5

    .end local v5    # "isImsEnabled":Z
    .local v18, "isImsEnabled":Z
    const-string v5, "Mobile Data: ["

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "] Roaming Data: ["

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "] Enhanced Data: ["

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "] Video setting: ["

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "] IPME setting: ["

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v12, v4, v15}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 198
    const-string v15, "mmtel"

    move/from16 v19, v8

    .end local v8    # "isVoLteEnabled":Z
    .local v19, "isVoLteEnabled":Z
    const-string v8, "mmtel-video"

    if-eqz v7, :cond_1b

    .line 199
    invoke-interface {v2, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 200
    move/from16 v20, v7

    .end local v7    # "isEnhancedDataOn":Z
    .local v20, "isEnhancedDataOn":Z
    const-string/jumbo v7, "smsip"

    invoke-interface {v2, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 206
    if-eqz v13, :cond_9

    if-nez v6, :cond_a

    :cond_9
    if-nez v13, :cond_c

    if-eqz v14, :cond_c

    .line 207
    :cond_a
    if-eqz v1, :cond_b

    .line 208
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 210
    :cond_b
    const-string v7, "VideoSetting off"

    invoke-virtual {v0, v3, v8, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    goto :goto_7

    .line 214
    :cond_c
    const-string v7, "MobileData unavailable"

    invoke-virtual {v0, v3, v8, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 221
    :goto_7
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-virtual {v11, v7}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v7

    if-eqz v7, :cond_1a

    if-eqz v9, :cond_1a

    .line 222
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v7

    move/from16 v21, v1

    .end local v1    # "isVideoSettingsOn":Z
    .local v21, "isVideoSettingsOn":Z
    array-length v1, v7

    move-object/from16 v22, v3

    const/4 v3, 0x0

    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v22, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_8
    if-ge v3, v1, :cond_e

    move/from16 v23, v1

    aget-object v1, v7, v3

    .line 223
    .local v1, "service":Ljava/lang/String;
    move/from16 v24, v6

    .end local v6    # "isDataRoamingOn":Z
    .local v24, "isDataRoamingOn":Z
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    move-object/from16 v25, v7

    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-static {v6, v1, v7}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_d

    .line 224
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "by switch + service "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 225
    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 222
    .end local v1    # "service":Ljava/lang/String;
    :cond_d
    add-int/lit8 v3, v3, 0x1

    move/from16 v1, v23

    move/from16 v6, v24

    move-object/from16 v7, v25

    goto :goto_8

    .line 230
    .end local v24    # "isDataRoamingOn":Z
    .restart local v6    # "isDataRoamingOn":Z
    :cond_e
    move/from16 v24, v6

    .end local v6    # "isDataRoamingOn":Z
    .restart local v24    # "isDataRoamingOn":Z
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    .line 231
    const-string/jumbo v3, "root/application/*"

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getConfigData(Landroid/content/Context;Ljava/lang/String;I)Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;

    move-result-object v1

    .line 234
    .local v1, "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    const-string v6, "defaultmsgappinuse"

    invoke-static {v3, v6, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    const/4 v6, 0x1

    if-ne v3, v6, :cond_f

    const/4 v3, 0x1

    goto :goto_9

    :cond_f
    const/4 v3, 0x0

    .line 236
    .local v3, "isDefaultAppInUsed":Z
    :goto_9
    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v6, "ChatAuth"

    invoke-virtual {v1, v6, v7}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-nez v6, :cond_10

    .line 237
    const-string v6, "CHAT is disabled in autoconfig so IM and CHATBOT filtered out "

    invoke-static {v12, v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 238
    const-string v6, "CHAT disabled in autoconfig"

    const-string v7, "im"

    invoke-virtual {v0, v2, v7, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 240
    const-string v7, "chatbot-communication"

    invoke-virtual {v0, v2, v7, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 243
    :cond_10
    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v6, "ftAuth"

    invoke-virtual {v1, v6, v7}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const-string v7, "FT disabled in autoconfig"

    if-nez v6, :cond_11

    .line 244
    const-string v6, "ft"

    invoke-virtual {v0, v2, v6, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 247
    :cond_11
    const-string v6, "ftHTTPCSURI"

    move/from16 v23, v9

    .end local v9    # "isRcsEnabled":Z
    .local v23, "isRcsEnabled":Z
    const-string v9, ""

    invoke-virtual {v1, v6, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_12

    .line 248
    const-string v6, "ft_http"

    invoke-virtual {v0, v2, v6, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 251
    :cond_12
    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string/jumbo v7, "standaloneMsgAuth"

    invoke-virtual {v1, v7, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;->readInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-nez v6, :cond_13

    .line 252
    const-string/jumbo v6, "slm"

    const-string v7, "SLM disabled in autoconfig"

    invoke-virtual {v0, v2, v6, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 255
    :cond_13
    if-eqz v10, :cond_16

    iget-boolean v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIstempIpmeOff:Z

    if-nez v6, :cond_16

    if-eqz v3, :cond_16

    if-eqz v13, :cond_14

    const/16 v6, 0x12

    move/from16 v7, p2

    if-eq v7, v6, :cond_15

    goto :goto_a

    :cond_14
    move/from16 v7, p2

    .line 271
    .end local v1    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v3    # "isDefaultAppInUsed":Z
    :cond_15
    move-object/from16 v25, v2

    move-object/from16 v3, v22

    goto/16 :goto_d

    .line 255
    .restart local v1    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .restart local v3    # "isDefaultAppInUsed":Z
    :cond_16
    move/from16 v7, p2

    .line 257
    :goto_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Remove IPME service by RcsUserSettings : ["

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "] Disalbe IPME temp : ["

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIstempIpmeOff:Z

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "] Default Msg App : ["

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, "] Roaming : ["

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 261
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v5

    if-eqz v5, :cond_18

    .line 262
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move-object/from16 v12, v22

    const/4 v9, 0x0

    .end local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v12, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_b
    if-ge v9, v6, :cond_17

    move-object/from16 v17, v1

    .end local v1    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .local v17, "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    aget-object v1, v5, v9

    .line 263
    .local v1, "service":Ljava/lang/String;
    move-object/from16 v25, v2

    .end local v2    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v25, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v2, "RCS service off"

    invoke-virtual {v0, v12, v1, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v12

    .line 262
    .end local v1    # "service":Ljava/lang/String;
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, v17

    move-object/from16 v2, v25

    goto :goto_b

    .end local v17    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v25    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v1, "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .restart local v2    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_17
    move-object/from16 v17, v1

    move-object/from16 v25, v2

    .end local v1    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v2    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v17    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .restart local v25    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object v3, v12

    goto :goto_d

    .line 266
    .end local v12    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v17    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v25    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v1    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .restart local v2    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_18
    move-object/from16 v17, v1

    move-object/from16 v25, v2

    .end local v1    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .end local v2    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v17    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .restart local v25    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getChatServiceList()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move-object/from16 v6, v22

    const/4 v5, 0x0

    .end local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v6, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_c
    if-ge v5, v2, :cond_19

    aget-object v9, v1, v5

    .line 267
    .local v9, "service":Ljava/lang/String;
    const-string v12, "IMPE service off"

    invoke-virtual {v0, v6, v9, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 266
    .end local v9    # "service":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    :cond_19
    move-object v3, v6

    .line 271
    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v17    # "rcsConfig":Lcom/sec/internal/ims/config/RcsConfigurationHelper$ConfigData;
    .local v3, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_d
    move-object/from16 v2, v25

    goto :goto_e

    .line 221
    .end local v21    # "isVideoSettingsOn":Z
    .end local v23    # "isRcsEnabled":Z
    .end local v24    # "isDataRoamingOn":Z
    .end local v25    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v1, "isVideoSettingsOn":Z
    .restart local v2    # "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v6, "isDataRoamingOn":Z
    .local v9, "isRcsEnabled":Z
    :cond_1a
    move/from16 v7, p2

    move/from16 v21, v1

    move-object/from16 v22, v3

    move/from16 v24, v6

    move/from16 v23, v9

    .line 277
    .end local v1    # "isVideoSettingsOn":Z
    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v6    # "isDataRoamingOn":Z
    .end local v9    # "isRcsEnabled":Z
    .restart local v21    # "isVideoSettingsOn":Z
    .restart local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v23    # "isRcsEnabled":Z
    .restart local v24    # "isDataRoamingOn":Z
    move-object/from16 v3, v22

    goto :goto_e

    .line 273
    .end local v20    # "isEnhancedDataOn":Z
    .end local v21    # "isVideoSettingsOn":Z
    .end local v22    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v23    # "isRcsEnabled":Z
    .end local v24    # "isDataRoamingOn":Z
    .restart local v1    # "isVideoSettingsOn":Z
    .restart local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v6    # "isDataRoamingOn":Z
    .restart local v7    # "isEnhancedDataOn":Z
    .restart local v9    # "isRcsEnabled":Z
    :cond_1b
    move/from16 v21, v1

    move/from16 v24, v6

    move/from16 v20, v7

    move/from16 v23, v9

    move/from16 v7, p2

    .end local v1    # "isVideoSettingsOn":Z
    .end local v6    # "isDataRoamingOn":Z
    .end local v7    # "isEnhancedDataOn":Z
    .end local v9    # "isRcsEnabled":Z
    .restart local v20    # "isEnhancedDataOn":Z
    .restart local v21    # "isVideoSettingsOn":Z
    .restart local v23    # "isRcsEnabled":Z
    .restart local v24    # "isDataRoamingOn":Z
    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 274
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 277
    :goto_e
    if-nez v19, :cond_1e

    .line 278
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v1

    array-length v5, v1

    move-object v6, v3

    const/4 v3, 0x0

    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v6, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_f
    if-ge v3, v5, :cond_1d

    aget-object v9, v1, v3

    .line 279
    .local v9, "service":Ljava/lang/String;
    const-string v12, "VoLTE disabled"

    invoke-virtual {v0, v6, v9, v12}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 281
    invoke-virtual {v9, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1c

    .line 282
    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v16, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    move-object/from16 v17, v1

    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v12, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    goto :goto_10

    .line 281
    :cond_1c
    move-object/from16 v17, v1

    .line 278
    .end local v9    # "service":Ljava/lang/String;
    :goto_10
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, v17

    goto :goto_f

    :cond_1d
    move-object v3, v6

    goto :goto_11

    .line 286
    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_1e
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 287
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 286
    invoke-static {v1, v8, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    const/4 v5, 0x1

    if-eq v1, v5, :cond_1f

    .line 288
    const-string v1, "ViLTE disabled"

    invoke-virtual {v0, v3, v8, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 293
    :cond_1f
    :goto_11
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 294
    const-string v1, "Temporal outside SIM swapped."

    invoke-virtual {v0, v3, v8, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 298
    :cond_20
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v11, v1}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v1

    if-nez v1, :cond_22

    .line 299
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v1

    array-length v5, v1

    move-object v6, v3

    const/4 v3, 0x0

    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_12
    if-ge v3, v5, :cond_21

    aget-object v8, v1, v3

    .line 300
    .local v8, "service":Ljava/lang/String;
    const-string v9, "Invalid autoconf ver"

    invoke-virtual {v0, v6, v8, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 299
    .end local v8    # "service":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_21
    move-object v3, v6

    .line 304
    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_22
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    invoke-static {v1, v4}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v1

    if-nez v1, :cond_24

    .line 305
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v1

    array-length v5, v1

    move-object v6, v3

    const/4 v3, 0x0

    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_13
    if-ge v3, v5, :cond_23

    aget-object v8, v1, v3

    .line 306
    .restart local v8    # "service":Ljava/lang/String;
    const-string v9, "No DualRCS"

    invoke-virtual {v0, v6, v8, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v6

    .line 305
    .end local v8    # "service":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_23
    move-object v3, v6

    .line 310
    .end local v6    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_24
    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 312
    return-object v3
.end method

.method public isReadyToRegister(I)Z
    .locals 4
    .param p1, "rat"    # I

    .line 357
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 358
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 359
    return v1

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 364
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 365
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v3, 0x10

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 366
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 367
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTtyMode(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 368
    :cond_1
    return v2

    .line 369
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v3, :cond_3

    .line 370
    return v2

    .line 371
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_4

    .line 372
    const-string v0, "RegiGvnAtt"

    const-string v1, "Task State is UpdateRegistering"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    return v2

    .line 376
    :cond_4
    return v1
.end method

.method public onPackageDataCleared(Landroid/net/Uri;)V
    .locals 5
    .param p1, "data"    # Landroid/net/Uri;

    .line 420
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v1, "onReceive: ACTION_PACKAGE_DATA_CLEARED is received"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 421
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 422
    .local v0, "dataClearedPackageName":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Intent received is packageName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mSamsungMsgPackage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mSamsungMsgPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnAtt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 425
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_1

    :cond_0
    if-eqz v0, :cond_1

    .line 426
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mSamsungMsgPackage:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mSamsungMsgPackage:Ljava/lang/String;

    .line 427
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mSamsungMsgPackage:Ljava/lang/String;

    .line 428
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 429
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 437
    :cond_1
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 8
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mIsPermanentStopped "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnAtt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", fail count : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mFailureCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 72
    if-gez p2, :cond_0

    .line 73
    const/4 p2, 0x0

    .line 76
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, 0x3e8

    if-nez v0, :cond_7

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 77
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 78
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 85
    :cond_1
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 87
    const-string v0, "onRegistrationError: Permanently prohibited."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsPermanentStopped:Z

    .line 90
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_2

    .line 91
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 92
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->resetPcscfList()V

    .line 94
    :cond_2
    return-void

    .line 95
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->USE_PROXY:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 103
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    .line 104
    .local v0, "usedPcscf":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "usedPcscf : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    if-lez v0, :cond_4

    move v1, v2

    goto :goto_0

    :cond_4
    move v1, v3

    :goto_0
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    .line 106
    .end local v0    # "usedPcscf":I
    goto :goto_2

    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 107
    const-string v0, "onRegistrationError: stack crashed."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v3, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 110
    return-void

    .line 116
    :cond_6
    if-nez p3, :cond_8

    .line 121
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    goto :goto_2

    .line 79
    :cond_7
    :goto_1
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mFailureCounter:I

    .line 80
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    .line 81
    const/4 p2, 0x1

    .line 82
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v6, p2

    mul-long/2addr v6, v4

    add-long/2addr v0, v6

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegiAt:J

    .line 83
    int-to-long v0, p2

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->startRetryTimer(J)V

    .line 130
    :cond_8
    :goto_2
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_9

    .line 131
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    .line 132
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mFailureCounter:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mFailureCounter:I

    .line 137
    if-nez p2, :cond_9

    .line 138
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->getWaitTime()I

    move-result p2

    .line 142
    :cond_9
    if-lez p2, :cond_a

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v2, p2

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegiAt:J

    .line 144
    int-to-long v0, p2

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->startRetryTimer(J)V

    goto :goto_3

    .line 146
    :cond_a
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v4, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    .line 149
    :goto_3
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRetryAfter:I

    .line 150
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 5
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 317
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

    const-string v1, "RegiGvnAtt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mNumOfPcscfIp:I

    const/4 v2, 0x1

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsValid:Z

    .line 327
    const-string v0, "mmtel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 328
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 329
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    .line 330
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 331
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 332
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x2b

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 333
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsValid:Z

    const-string v4, "Sip Error[MMTEL]. DeRegister.."

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_1

    .line 335
    :cond_2
    const-string v0, "im"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 336
    const-string v0, "ft"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 337
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 338
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mContext:Landroid/content/Context;

    const/4 v3, -0x1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 339
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 338
    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v0

    if-ne v0, v2, :cond_4

    .line 340
    const-string/jumbo v0, "onSipError: [IPME] try re-register after forbidden"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIstempIpmeOff:Z

    .line 343
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x89

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendEmptyMessage(I)Z

    .line 346
    :cond_5
    :goto_1
    return-object p2
.end method

.method public releaseThrottle(I)V
    .locals 2
    .param p1, "releaseCase"    # I

    .line 381
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 383
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsPermanentStopped:Z

    goto :goto_0

    .line 384
    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 387
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsPermanentStopped:Z

    .line 388
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mFailureCounter:I

    .line 389
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mRegiAt:J

    .line 390
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->stopRetryTimer()V

    .line 393
    :cond_1
    :goto_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsPermanentStopped:Z

    if-nez v0, :cond_2

    .line 394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseThrottle: case by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnAtt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    :cond_2
    return-void
.end method

.method public updatePcscfIpList(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 407
    .local p1, "pcscfIpList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 408
    const-string v0, "RegiGvnAtt"

    const-string/jumbo v1, "updatePcscfIpList: null P-CSCF list!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    return-void

    .line 412
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mNumOfPcscfIp:I

    .line 413
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mPcscfIpList:Ljava/util/List;

    .line 414
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mCurPcscfIpIdx:I

    .line 415
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mNumOfPcscfIp:I

    if-lez v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorAtt;->mIsValid:Z

    .line 416
    return-void
.end method
