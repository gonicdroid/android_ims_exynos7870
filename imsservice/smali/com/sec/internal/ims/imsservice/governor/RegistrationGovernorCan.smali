.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorCan.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnCan"


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 0
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 63
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 65
    return-void
.end method


# virtual methods
.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 227
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 228
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 231
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_1

    .line 232
    const-string v0, "VoPS Off"

    const-string v1, "mmtel-video"

    invoke-virtual {p0, p1, v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 233
    const-string v1, "mmtel"

    invoke-virtual {p0, p1, v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 234
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 235
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VTR:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    .line 236
    const-string/jumbo v1, "smsip"

    invoke-virtual {p0, p1, v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 239
    :cond_1
    return-object p1
.end method

.method public checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/RegisterTask;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 364
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 365
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 367
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    if-eqz p2, :cond_7

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    if-nez v1, :cond_0

    goto :goto_2

    .line 371
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 373
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 374
    .local v3, "pcscf":Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 375
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    .end local v3    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 385
    :cond_3
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv4Address()Z

    move-result v2

    const-string v3, "RegiGvnCan"

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v4, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 386
    :cond_4
    const-string v2, "ipv4"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 389
    .local v4, "pcscf":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 390
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 392
    .end local v4    # "pcscf":Ljava/lang/String;
    :cond_5
    goto :goto_1

    .line 395
    :cond_6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ValidPcscfIp: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    return-object v0

    .line 368
    :cond_7
    :goto_2
    return-object v0
.end method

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

    .line 156
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 157
    .local v2, "phoneId":I
    invoke-super/range {p0 .. p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->filterService(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v3

    .line 158
    .local v3, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mContext:Landroid/content/Context;

    const/4 v5, -0x1

    invoke-static {v4, v5, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v6, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v5

    .line 160
    .local v4, "isRcsEnabledByUser":Z
    :goto_0
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    const-string v9, "mmtel-video"

    const/16 v10, 0x12

    const-string v11, "MobileData unavailable"

    const-string v12, "RegiGvnCan"

    if-ne v7, v8, :cond_5

    .line 161
    const-string v7, "im"

    const-string v8, "ft_http"

    if-eq v1, v10, :cond_2

    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mContext:Landroid/content/Context;

    .line 162
    invoke-static {v13}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v13

    if-eqz v13, :cond_1

    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 163
    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v13

    invoke-static {v13}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->isDataUsageExceeded()Z

    move-result v13

    if-eqz v13, :cond_2

    .line 164
    :cond_1
    const-string v6, "Remove IM, FT, mmtel-video when Mobile Data off or limited"

    invoke-static {v12, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    invoke-virtual {v0, v3, v8, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 166
    invoke-virtual {v0, v3, v7, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 167
    invoke-virtual {v0, v3, v9, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    goto :goto_2

    .line 169
    :cond_2
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v11}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v11

    .line 170
    .local v11, "isNetworkInRoaming":Z
    sget-object v13, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mContext:Landroid/content/Context;

    sget v15, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->DATA_ROAMING_UNKNOWN:I

    invoke-virtual {v13, v14, v15}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v13

    sget v14, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->ROAMING_DATA_ENABLED:I

    if-ne v13, v14, :cond_3

    goto :goto_1

    :cond_3
    move v6, v5

    .line 172
    .local v6, "isDataRoamingOn":Z
    :goto_1
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "isNetworkInRoaming "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, " isDataRoamingOn "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    if-eqz v11, :cond_4

    if-nez v6, :cond_4

    .line 175
    const-string v13, "Remove IM and FT, mmtel-video when dataRoaming is Disabled"

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    const-string v13, "DataRoaming Disabled"

    invoke-virtual {v0, v3, v8, v13}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 177
    invoke-virtual {v0, v3, v7, v13}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 178
    invoke-virtual {v0, v3, v9, v13}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 180
    .end local v6    # "isDataRoamingOn":Z
    .end local v11    # "isNetworkInRoaming":Z
    :cond_4
    goto :goto_2

    .line 181
    :cond_5
    if-eq v1, v10, :cond_7

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mContext:Landroid/content/Context;

    .line 182
    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 183
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->isDataUsageExceeded()Z

    move-result v6

    if-eqz v6, :cond_7

    .line 184
    :cond_6
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_7

    .line 185
    invoke-virtual {v0, v3, v9, v11}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 190
    :cond_7
    :goto_2
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_8

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v6

    const-string v7, "ims"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 191
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isLegacy3gppNetwork(I)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 192
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    return-object v5

    .line 195
    :cond_8
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v6

    .line 196
    .local v6, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 197
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mContext:Landroid/content/Context;

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 199
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-static {v8, v2, v9}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    .line 198
    invoke-static {v7, v2, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getRcsEnabledServiceList(Landroid/content/Context;ILjava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 200
    .local v7, "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    move-object v11, v3

    move v3, v5

    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v11, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_3
    if-ge v3, v9, :cond_a

    aget-object v13, v8, v3

    .line 201
    .local v13, "service":Ljava/lang/String;
    invoke-interface {v7, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_9

    .line 202
    const-string v14, "Disable from ACS"

    invoke-virtual {v0, v11, v13, v14}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v11

    .line 200
    .end local v13    # "service":Ljava/lang/String;
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 207
    :cond_a
    if-nez v4, :cond_c

    .line 208
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getChatServiceList()[Ljava/lang/String;

    move-result-object v3

    array-length v8, v3

    :goto_4
    if-ge v5, v8, :cond_c

    aget-object v9, v3, v5

    .line 209
    .local v9, "service":Ljava/lang/String;
    const-string v13, "chatservice off"

    invoke-virtual {v0, v11, v9, v13}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v11

    .line 208
    .end local v9    # "service":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 196
    .end local v7    # "enabledRcsServices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v11    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_b
    move-object v11, v3

    .line 215
    .end local v3    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v11    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->getVoiceTechType()I

    move-result v3

    if-eqz v3, :cond_d

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 216
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v3

    if-eq v3, v10, :cond_d

    .line 217
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Volte : OFF, RAT : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 219
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 222
    :cond_d
    return-object v11
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 4
    .param p1, "rat"    # I

    .line 401
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const/16 v0, 0x12

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 407
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 408
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 409
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 410
    return v1

    .line 412
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isLocationServiceEnabled()Z

    move-result v1

    if-nez v1, :cond_2

    .line 413
    const-string v1, "RegiGvnCan"

    const-string v3, "locationService is disabled"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    return v2

    .line 417
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 421
    :cond_3
    return v2

    .line 403
    .end local v0    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :cond_4
    :goto_0
    return v1
.end method

.method public isReadyToRegister(I)Z
    .locals 10
    .param p1, "rat"    # I

    .line 70
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationList()Ljava/util/Map;

    move-result-object v0

    .line 71
    .local v0, "mRegistrationList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/ims/ImsRegistration;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/ImsRegistration;

    .line 72
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    const-string v2, ""

    .line 74
    .local v2, "gid":Ljava/lang/String;
    const-string v3, "RegiGvnCan"

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 75
    invoke-virtual {v1}, Lcom/sec/ims/ImsRegistration;->getServices()Ljava/util/Set;

    move-result-object v5

    .line 76
    .local v5, "oldSvc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getServiceForNetwork: registered service "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-interface {v6, v7, p1, v4, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v6

    .line 80
    .local v6, "newSvc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getServiceForNetwork: new service "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-eq v7, v8, :cond_0

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VTR:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_1

    :cond_0
    if-eqz v6, :cond_1

    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-interface {v6, v5}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 83
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v7

    if-eqz v7, :cond_1

    .line 84
    const-string v7, "Call going on so registration blocked as per requirement for Bell"

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    return v4

    .line 89
    .end local v5    # "oldSvc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v6    # "newSvc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_1
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SASKTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v6, :cond_2

    const/16 v5, 0xd

    if-ne p1, v5, :cond_2

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 90
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->getVopsIndication(I)Lcom/sec/internal/ims/util/VoPsIndication;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v5, v6, :cond_2

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 91
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v5

    if-eqz v5, :cond_2

    .line 92
    const-string v5, "isReadyToRegister: Sasktel if VOPS is not supported in LTE rat when call is ongoing"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    return v4

    .line 96
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 98
    .local v5, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v5, :cond_4

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v7, :cond_3

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_4

    :cond_3
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 99
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v6, v7, :cond_4

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasEmergencyCall(I)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 100
    return v4

    .line 102
    :cond_4
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_5

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 103
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v6

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v6, v8, :cond_5

    .line 104
    return v7

    .line 105
    :cond_5
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_6

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VTR:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_6

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->SASKTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_6

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->WIND:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_6

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 106
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-interface {v6, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v6

    if-eqz v6, :cond_6

    .line 107
    return v4

    .line 110
    :cond_6
    const/16 v6, 0x12

    if-ne p1, v6, :cond_8

    .line 111
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->isWiFiSettingOn()Z

    move-result v8

    if-eqz v8, :cond_7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v8

    if-nez v8, :cond_8

    .line 112
    :cond_7
    const-string v6, "isReadyToRegister: Wifi Calling or Wifi turned off, RAT is not updated at framework side"

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    return v4

    .line 117
    :cond_8
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_9

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v8}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v8

    if-eqz v8, :cond_9

    .line 118
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v8}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getGroupIdLevel1()Ljava/lang/String;

    move-result-object v2

    .line 119
    if-eq p1, v6, :cond_9

    const-string v6, "BA"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 120
    const-string v6, "isReadyToRegister: No Volte roaming support for TBT"

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    return v4

    .line 125
    :cond_9
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v6

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v6, v8, :cond_a

    .line 126
    return v4

    .line 127
    :cond_a
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v6, v6, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v6, :cond_b

    .line 128
    const-string v6, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    return v4

    .line 132
    :cond_b
    return v7
.end method

.method public isThrottled()Z
    .locals 6

    .line 426
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentStopped:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 427
    return v1

    .line 430
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentPdnFailed:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 431
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xb

    if-ne v0, v2, :cond_1

    .line 432
    return v1

    .line 435
    :cond_1
    iget-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegiAt:J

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

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 273
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 274
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->getPdnFailureReasons()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->isMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 275
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_2

    .line 276
    const-string v0, "RegiGvnCan"

    const-string v1, "call pdn disconnect to clear off state.. : "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VTR:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->EASTLINK:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SASKTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 279
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentPdnFailed:Z

    .line 281
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 282
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 283
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->onPdnDisconnected(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    .line 286
    :cond_2
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 7
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mIsPermanentStopped "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnCan"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", fail count : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mFailureCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 297
    if-gez p2, :cond_0

    .line 298
    const/4 p2, 0x0

    .line 301
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const-wide/16 v3, 0x3e8

    if-nez v0, :cond_a

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 302
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 303
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 315
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x1

    if-eqz v0, :cond_2

    .line 316
    const-string v0, "onRegistrationError: stack crashed."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v5, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 318
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 319
    return-void

    .line 320
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->ERROR_4XX:Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->equals(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->ERROR_5XX:Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;

    .line 321
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->equals(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->ERROR_6XX:Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;

    .line 322
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->equals(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 335
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 336
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mFailureCounter:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mFailureCounter:I

    .line 337
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    .line 338
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mNumOfPcscfIp:I

    if-ne v0, v1, :cond_7

    .line 339
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_7

    .line 340
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 341
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->resetPcscfList()V

    goto :goto_1

    .line 323
    :cond_4
    :goto_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 325
    const-string v0, "onRegistrationError: Permanently prohibited."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentStopped:Z

    .line 327
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_5

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_5

    .line 328
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 329
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->resetPcscfList()V

    .line 331
    :cond_5
    return-void

    .line 333
    :cond_6
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mFailureCounter:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mFailureCounter:I

    .line 334
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    .line 346
    :cond_7
    :goto_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_8

    .line 347
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    .line 350
    :cond_8
    if-nez p2, :cond_9

    .line 351
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->getWaitTime()I

    move-result p2

    .line 354
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegiAt:J

    .line 355
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->startRetryTimer(J)V

    .line 356
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRetryAfter:I

    goto :goto_4

    .line 304
    :cond_a
    :goto_2
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mFailureCounter:I

    .line 305
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurPcscfIpIdx:I

    .line 306
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 307
    const/16 p2, 0x80

    goto :goto_3

    .line 309
    :cond_b
    const/4 p2, 0x1

    .line 311
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegiAt:J

    .line 312
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->startRetryTimer(J)V

    .line 313
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRetryAfter:I

    .line 359
    :goto_4
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 5
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 137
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

    const-string v1, "RegiGvnCan"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    const-string v0, "mmtel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 140
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 141
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KOODO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_4

    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 142
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 143
    :cond_1
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->removeCurrentPcscfAndInitialRegister(Z)V

    goto :goto_0

    .line 145
    :cond_2
    const-string v0, "im"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "ft"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 146
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 147
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v2, 0x2b

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 148
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsValid:Z

    const-string v4, "SIP ERROR[IM] : FORBIDDEN. DeRegister.."

    invoke-interface {v0, v2, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 151
    :cond_4
    :goto_0
    return-object p2
.end method

.method public releaseThrottle(I)V
    .locals 2
    .param p1, "releaseCase"    # I

    .line 247
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 248
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentStopped:Z

    .line 249
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentPdnFailed:Z

    goto :goto_0

    .line 250
    :cond_0
    const/4 v1, 0x4

    if-ne p1, v1, :cond_1

    .line 251
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentStopped:Z

    .line 252
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentPdnFailed:Z

    .line 253
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mCurImpu:I

    goto :goto_0

    .line 254
    :cond_1
    const/4 v1, 0x6

    if-ne p1, v1, :cond_2

    .line 255
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mRegiAt:J

    goto :goto_0

    .line 256
    :cond_2
    const/16 v1, 0x9

    if-ne p1, v1, :cond_3

    .line 257
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentPdnFailed:Z

    .line 260
    :cond_3
    :goto_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentStopped:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCan;->mIsPermanentPdnFailed:Z

    if-nez v0, :cond_5

    .line 261
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseThrottle: case by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnCan"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    :cond_5
    return-void
.end method
