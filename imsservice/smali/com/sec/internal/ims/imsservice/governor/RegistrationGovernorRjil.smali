.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorRjil.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnRjil"


# instance fields
.field private mLastPcscfList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 1
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 50
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mLastPcscfList:Ljava/util/List;

    .line 51
    return-void
.end method

.method static synthetic lambda$filterService$0(Ljava/util/List;Ljava/lang/String;)Z
    .locals 1
    .param p0, "enabledRcsSvcsByAcs"    # Ljava/util/List;
    .param p1, "rcsSvc"    # Ljava/lang/String;

    .line 306
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method


# virtual methods
.method public checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;
    .locals 7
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

    .line 334
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 335
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 336
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    if-eqz p2, :cond_6

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 340
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 341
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

    .line 342
    .local v3, "pcscf":Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 343
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 345
    .end local v3    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 348
    :cond_3
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv4Address()Z

    move-result v2

    const-string v3, "]"

    const-string v4, "RegiGvnRjil["

    if-eqz v2, :cond_5

    .line 349
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "ipv4"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 351
    .local v5, "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 352
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 354
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 356
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ValidPcscfIp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    return-object v0

    .line 337
    :cond_6
    :goto_2
    return-object v0
.end method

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

    .line 253
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 254
    .local v3, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 255
    .local v4, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 256
    .local v5, "phoneId":I
    const-string v6, "RegiGvnRjil"

    if-eqz v1, :cond_d

    .line 257
    invoke-interface {v4, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 264
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    .line 265
    const-string v8, "ims"

    invoke-static {v7, v8, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-ne v7, v9, :cond_0

    move v7, v9

    goto :goto_0

    :cond_0
    move v7, v8

    .line 266
    .local v7, "isImsEnabled":Z
    :goto_0
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    .line 267
    const-string/jumbo v11, "volte"

    invoke-static {v10, v11, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v9, :cond_1

    move v10, v9

    goto :goto_1

    :cond_1
    move v10, v8

    .line 269
    .local v10, "isVolteEnabled":Z
    :goto_1
    if-nez v7, :cond_2

    .line 270
    const-string v8, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v6, v5, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 271
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v6, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 272
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    return-object v6

    .line 275
    :cond_2
    if-eqz v10, :cond_5

    .line 276
    const-string v11, "Forcefully change voiceCall_type to PS(App checks value for making VOLTE Call)"

    invoke-static {v6, v5, v11}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 277
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    invoke-static {v11, v8, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 278
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    move v13, v8

    :goto_2
    if-ge v13, v12, :cond_5

    aget-object v14, v11, v13

    .line 279
    .local v14, "service":Ljava/lang/String;
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    invoke-static {v15, v14, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v15

    if-ne v15, v9, :cond_3

    .line 280
    invoke-interface {v3, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 282
    :cond_3
    const-string v15, "mmtel"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_4

    .line 283
    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v16, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v15, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 278
    .end local v14    # "service":Ljava/lang/String;
    :cond_4
    :goto_3
    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x0

    goto :goto_2

    .line 290
    :cond_5
    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->applyMpsSettings(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v3

    .line 293
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v8

    .line 294
    .local v8, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    const-string v12, "defaultmsgappinuse"

    invoke-static {v11, v12, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v11

    if-ne v11, v9, :cond_6

    move v11, v9

    goto :goto_4

    :cond_6
    const/4 v11, 0x0

    .line 296
    .local v11, "isDefaultMessageAppUsed":Z
    :goto_4
    if-eqz v11, :cond_9

    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v12

    if-eqz v12, :cond_9

    .line 297
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    const/4 v14, 0x0

    :goto_5
    if-ge v14, v13, :cond_8

    aget-object v15, v12, v14

    .line 298
    .local v15, "service":Ljava/lang/String;
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    invoke-static {v1, v15, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v9, :cond_7

    .line 299
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "by switch + service "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v5, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 300
    invoke-interface {v3, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 297
    .end local v15    # "service":Ljava/lang/String;
    :cond_7
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    const/4 v9, 0x1

    goto :goto_5

    .line 303
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "filterServices: enabled RCS services by switch: "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mContext:Landroid/content/Context;

    iget-object v12, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 305
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v12

    invoke-static {v9, v5, v12}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v9

    .line 304
    invoke-static {v1, v5, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getRcsEnabledServiceList(Landroid/content/Context;ILjava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 306
    .local v1, "enabledRcsSvcsByAcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v9

    new-instance v12, Lcom/sec/internal/ims/imsservice/governor/-$$Lambda$RegistrationGovernorRjil$tROZAdU8AG4S1fWY0IQ0CchPpMI;

    invoke-direct {v12, v1}, Lcom/sec/internal/ims/imsservice/governor/-$$Lambda$RegistrationGovernorRjil$tROZAdU8AG4S1fWY0IQ0CchPpMI;-><init>(Ljava/util/List;)V

    invoke-interface {v9, v12}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v9

    new-instance v12, Lcom/sec/internal/ims/imsservice/governor/-$$Lambda$RegistrationGovernorRjil$tpWvVSWjPRx8RgzBh9o0qXKlS5M;

    invoke-direct {v12, v0, v4}, Lcom/sec/internal/ims/imsservice/governor/-$$Lambda$RegistrationGovernorRjil$tpWvVSWjPRx8RgzBh9o0qXKlS5M;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;Ljava/util/Set;)V

    .line 307
    invoke-interface {v9, v12}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    .line 310
    .end local v1    # "enabledRcsSvcsByAcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_9
    const/16 v1, 0xd

    if-ne v2, v1, :cond_a

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 311
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v1

    const/16 v9, 0xb

    if-ne v1, v9, :cond_a

    .line 312
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 313
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 314
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 315
    return-object v3

    .line 319
    :cond_a
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 320
    invoke-interface {v4, v3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 323
    :cond_b
    const-string v1, "im"

    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "ec"

    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 325
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v9, "No RCS services, Remove options"

    invoke-static {v6, v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->i(Ljava/lang/String;ILjava/lang/String;)V

    .line 326
    const-string/jumbo v1, "options"

    invoke-interface {v4, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 329
    :cond_c
    return-object v4

    .line 259
    .end local v7    # "isImsEnabled":Z
    .end local v8    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v10    # "isVolteEnabled":Z
    .end local v11    # "isDefaultMessageAppUsed":Z
    :cond_d
    const-string v1, "filterServices: services null"

    invoke-static {v6, v5, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 260
    return-object v4
.end method

.method public isReadyToRegister(I)Z
    .locals 7
    .param p1, "rat"    # I

    .line 197
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 199
    .local v0, "phoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 200
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v3, :cond_0

    .line 201
    return v2

    .line 204
    :cond_0
    const/16 v1, 0xd

    const/16 v3, 0x12

    const/4 v4, 0x0

    const-string v5, "RegiGvnRjil"

    if-eq p1, v1, :cond_1

    if-eq p1, v3, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 205
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v1

    const/16 v6, 0xb

    if-ne v1, v6, :cond_1

    .line 206
    const-string v1, "isReadyToRegister: No proper network"

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 207
    return v4

    .line 210
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v6, :cond_2

    .line 211
    const-string v1, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 212
    return v4

    .line 213
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v1, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v1, :cond_3

    .line 214
    const-string v1, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 215
    return v4

    .line 218
    :cond_3
    if-eq p1, v3, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 219
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v3

    invoke-interface {v1, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 220
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->allowRoaming()Z

    move-result v1

    if-nez v1, :cond_4

    .line 221
    const-string v1, "isReadyToRegister: roaming is not allowed."

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 222
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 223
    return v4

    .line 226
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ims"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 227
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-interface {v1, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 228
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isEpdgHandoverInProgress()Z

    move-result v1

    if-nez v1, :cond_6

    .line 229
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->isSrvccCase()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 230
    const-string v1, "isReadyToRegister: SRVCC case"

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 232
    :cond_5
    const-string v1, "isReadyToRegister: call state is not idle"

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 233
    return v4

    .line 238
    :cond_6
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v1

    if-eqz v1, :cond_7

    return v2

    .line 240
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v6, 0x31

    invoke-interface {v1, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 241
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 242
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v3, :cond_8

    .line 243
    const-string v1, "isReadyToRegister: networkModeChangeTimer Running."

    invoke-static {v5, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 244
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_NW_MODE_CHANGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 245
    return v4

    .line 248
    :cond_8
    return v2
.end method

.method public isSrvccCase()Z
    .locals 2

    .line 363
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 364
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v1, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_2_G:I

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 366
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

    .line 363
    :goto_0
    return v0
.end method

.method public synthetic lambda$filterService$1$RegistrationGovernorRjil(Ljava/util/Set;Ljava/lang/String;)V
    .locals 1
    .param p1, "filteredServices"    # Ljava/util/Set;
    .param p2, "disabledSvc"    # Ljava/lang/String;

    .line 307
    const-string v0, "Disable from ACS."

    invoke-virtual {p0, p1, p2, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    return-void
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnRjil["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    .line 373
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_1

    .line 374
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    .line 375
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mNumOfPcscfIp:I

    if-lt v0, v2, :cond_0

    .line 376
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    .line 378
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 379
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "call state changed"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_0

    .line 381
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 383
    :goto_0
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 8
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnRjil["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mNumOfPcscfIp "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mNumOfPcscfIp:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mFailureCounter "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mIsPermanentStopped "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mIsPermanentStopped:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationError : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", fail count : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 62
    if-gez p2, :cond_0

    .line 63
    const/4 p2, 0x0

    .line 66
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    if-nez v0, :cond_c

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 67
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    .line 75
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mFailureCounter:I

    const/4 v6, 0x1

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mFailureCounter:I

    .line 76
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    .line 78
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    const-string v7, "onRegistrationError: Permanently prohibited."

    if-nez v0, :cond_5

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 79
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_0

    .line 104
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 105
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mNumOfPcscfIp:I

    if-ne v0, v1, :cond_9

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_9

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 108
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->resetPcscfList()V

    goto/16 :goto_2

    .line 111
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: stack crashed."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 115
    return-void

    .line 116
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorSwa;->AKA_CHANLENGE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 117
    const-string v0, "RegiGvnRjil"

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x47

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 119
    iput-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mIsPermanentStopped:Z

    .line 120
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->resetPcscfList()V

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v2, "Aka challenge timeout"

    invoke-interface {v0, v1, v6, v5, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 124
    return-void

    .line 81
    :cond_5
    :goto_0
    if-nez p3, :cond_8

    .line 85
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->checkEmergencyInProgress(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: No Need to permant fail in emergency registering"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 88
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iput-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mIsPermanentStopped:Z

    .line 92
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_7

    .line 93
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_7

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 95
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->resetPcscfList()V

    .line 97
    :cond_7
    return-void

    .line 100
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRegistrationError: 403 is received for Re-REG, retry according to RFC 5626."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :cond_9
    :goto_2
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_a

    .line 128
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    .line 131
    :cond_a
    if-nez p2, :cond_b

    .line 132
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->getWaitTime()I

    move-result p2

    .line 135
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegiAt:J

    .line 136
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->startRetryTimer(J)V

    .line 137
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRetryAfter:I

    goto :goto_4

    .line 68
    :cond_c
    :goto_3
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mFailureCounter:I

    .line 69
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurPcscfIpIdx:I

    .line 70
    const/4 p2, 0x1

    .line 71
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegiAt:J

    .line 72
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->startRetryTimer(J)V

    .line 73
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRetryAfter:I

    .line 139
    :goto_4
    return-void
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 2
    .param p1, "callState"    # I

    .line 185
    if-nez p1, :cond_0

    .line 186
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mLastPcscfList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnRjil["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RJIL Specific: Delayed P-CSCF change when call state changed to idle"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mLastPcscfList:Ljava/util/List;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->updatePcscfIpList(Ljava/util/List;)V

    .line 190
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mLastPcscfList:Ljava/util/List;

    .line 193
    :cond_0
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 3
    .param p1, "releaseCase"    # I

    .line 146
    const/4 v0, 0x0

    const/4 v1, 0x4

    if-ne p1, v1, :cond_0

    .line 147
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mIsPermanentStopped:Z

    .line 148
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mCurImpu:I

    goto :goto_0

    .line 149
    :cond_0
    if-nez p1, :cond_1

    .line 150
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mIsPermanentStopped:Z

    goto :goto_0

    .line 151
    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 152
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mIsPermanentStopped:Z

    .line 155
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mIsPermanentStopped:Z

    if-nez v0, :cond_3

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnRjil["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "releaseThrottle: case by "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_3
    return-void
.end method

.method public updatePcscfIpList(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 169
    .local p1, "pcscfIpList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v0, "]"

    const-string v1, "RegiGvnRjil["

    if-nez p1, :cond_0

    .line 170
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "updatePcscfIpList: null P-CSCF list!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    return-void

    .line 174
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v2

    if-eqz v2, :cond_1

    .line 175
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RJIL Specific: Delaying P-CSCF change as call is in progress"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->mLastPcscfList:Ljava/util/List;

    goto :goto_0

    .line 178
    :cond_1
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->updatePcscfIpList(Ljava/util/List;)V

    .line 180
    :goto_0
    return-void
.end method
