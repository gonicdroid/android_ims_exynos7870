.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorRcsJibe.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnRcs"


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 0
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 52
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 53
    return-void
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

    .line 76
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 77
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 78
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    const/4 v2, 0x0

    .line 80
    .local v2, "hasipv4address":Z
    if-eqz p2, :cond_b

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 84
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PcscfIp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RegiGvnRcs"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 88
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 89
    .local v5, "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 90
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 95
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 96
    .restart local v5    # "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 97
    const/4 v2, 0x1

    .line 98
    goto :goto_2

    .line 100
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 102
    :cond_5
    :goto_2
    if-eqz v2, :cond_9

    .line 103
    const-string v3, "ipv4"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 105
    const-string v3, "Don\'t use ipv6 addr for RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 109
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 110
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 111
    .restart local v5    # "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 112
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_7
    goto :goto_3

    :cond_8
    goto :goto_4

    .line 117
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 118
    const-string v3, "Ipv4 pcscf addr isn\'t exist for RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 123
    :cond_a
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ValidPcscfIp: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    return-object v0

    .line 81
    :cond_b
    :goto_5
    return-object v0
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 3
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

    .line 57
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->filterService(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v0

    .line 59
    .local v0, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/16 v1, 0x12

    if-eq p2, v1, :cond_0

    .line 60
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 61
    const-string v1, "RegiGvnRcs"

    const-string v2, "filterService: Mobile data OFF!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    return-object v1

    .line 65
    :cond_0
    return-object v0
.end method

.method public isReadyToRegister(I)Z
    .locals 10
    .param p1, "rat"    # I

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 142
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const-string v3, "RegiGvnRcs"

    const/4 v4, 0x0

    if-eq v1, v2, :cond_7

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v1, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 147
    :cond_0
    const/16 v1, 0x12

    if-eq p1, v1, :cond_3

    .line 148
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v1

    iget-boolean v1, v1, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->allowRoaming()Z

    move-result v1

    if-nez v1, :cond_1

    .line 149
    const-string v1, "isReadyToRegister: IMS roaming is not allowed."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 151
    return v4

    .line 154
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v1

    if-eqz v1, :cond_3

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_3

    .line 157
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    .line 158
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 159
    .local v1, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasCsCall(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 160
    const-string v2, "isReadyToRegister: TelephonyCallStatus is not idle (CS call)"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    return v4

    .line 166
    .end local v1    # "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 167
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    const-string/jumbo v5, "rcs_pre_consent"

    invoke-static {v1, v2, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v1

    .line 168
    .local v1, "rcsPreConsent":I
    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isSea()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isOce()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isMea()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isSwa()Z

    move-result v5

    if-nez v5, :cond_5

    .line 173
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v5

    .line 174
    .local v5, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 175
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    const-string/jumbo v8, "version"

    invoke-static {v8, v7}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, -0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 174
    invoke-static {v6, v7, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 176
    .local v6, "configVersion":I
    if-gtz v6, :cond_5

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 177
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    .line 176
    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v7

    if-ne v7, v8, :cond_5

    .line 178
    const-string v2, "isReadyToRegister: User don\'t try RCS service yet"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    return v4

    .line 183
    .end local v5    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v6    # "configVersion":I
    :cond_5
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 184
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    .line 183
    const-string v7, "defaultmsgappinuse"

    invoke-static {v5, v7, v6}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v2, :cond_6

    .line 185
    const-string v2, "isReadyToRegister: Default MSG app isn\'t used for RCS"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    return v4

    .line 188
    :cond_6
    return v2

    .line 143
    .end local v1    # "rcsPreConsent":I
    :cond_7
    :goto_0
    const-string v1, "isReadyToRegister: REGISTERING or during update registration."

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    return v4
.end method

.method public onPackageDataCleared(Landroid/net/Uri;)V
    .locals 5
    .param p1, "data"    # Landroid/net/Uri;

    .line 220
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v1, "onReceive: ACTION_PACKAGE_DATA_CLEARED is received"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 221
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 222
    .local v0, "dataClearedPackageName":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Intent received is packageName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mSamsungMsgPackage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mSamsungMsgPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnRcs"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 225
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_1

    :cond_0
    if-eqz v0, :cond_1

    .line 226
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mSamsungMsgPackage:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mSamsungMsgPackage:Ljava/lang/String;

    .line 227
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mSamsungMsgPackage:Ljava/lang/String;

    .line 228
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 229
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 237
    :cond_1
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 5
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 129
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

    const-string v1, "RegiGvnRcs"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    const-string v0, "im"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ft"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 131
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x2b

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mIsValid:Z

    const-string v4, "SIP ERROR[IM] : FORBIDDEN. DeRegister.."

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 136
    :cond_1
    return-object p2
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 11
    .param p1, "callState"    # I

    .line 193
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 194
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 195
    .local v0, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 196
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 197
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onTelephonyCallStatusChanged: callState = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RegiGvnRcs"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasCsCall(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 203
    if-eqz v1, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 204
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v3

    const/16 v5, 0x12

    if-eq v3, v5, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 205
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v3, v5, :cond_0

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 206
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v5, :cond_2

    .line 207
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->USCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_1

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_1

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_1

    .line 208
    const-string v3, "CS call. Don\'t Trigger deregister for Google RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 210
    :cond_1
    const-string v3, "CS call. Trigger deregister for RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v4, 0x7

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 212
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRcsJibe;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const-string v10, "CS call. Trigger deregister for RCS"

    invoke-interface/range {v5 .. v10}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    .line 216
    :cond_2
    :goto_0
    return-void
.end method
