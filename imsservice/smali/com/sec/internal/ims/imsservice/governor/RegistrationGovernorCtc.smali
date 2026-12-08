.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorCtc.java"


# static fields
.field private static final DEFAULT_TIMS_TIMER:I = 0x2da

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnCtc"

.field private static final VoltesettingOff:I = 0x83


# instance fields
.field protected final mRegRetryTime:[I


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 1
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 63
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 57
    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegRetryTime:[I

    .line 64
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->updateEutranValues()V

    .line 65
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1e
        0x3c
        0x78
        0xf0
        0x1e0
    .end array-data
.end method

.method private isDeregisterWithVoPSNeeded()Z
    .locals 3

    .line 244
    const/4 v0, 0x0

    .line 246
    .local v0, "result":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v2, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 247
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    .line 248
    const/4 v0, 0x1

    .line 251
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDeregisterWithVoPSNeeded ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnCtc"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    return v0
.end method

.method private updateEutranValues()V
    .locals 3

    .line 309
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v1, "mmtel"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 311
    return-void

    .line 314
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->getVoiceTechType(I)I

    move-result v0

    .line 315
    .local v0, "voiceTech":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateEutranValues : voiceTech : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnCtc"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    if-nez v0, :cond_2

    .line 318
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v2, 0x83

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 319
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->removeMessages(I)V

    .line 322
    :cond_1
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->notifyVoLteOnOffToRil(Z)V

    goto :goto_0

    .line 323
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 324
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_3

    .line 326
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->notifyVoLteOnOffToRil(Z)V

    .line 328
    :cond_3
    :goto_0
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

    .line 90
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 91
    .local v1, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/HashSet;

    move-object/from16 v3, p1

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 92
    .local v2, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mContext:Landroid/content/Context;

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 93
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 92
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

    .line 94
    .local v4, "isImsEnabled":Z
    :goto_0
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mContext:Landroid/content/Context;

    iget-object v8, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 95
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    .line 94
    const-string/jumbo v9, "volte"

    invoke-static {v7, v9, v8}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v6, :cond_1

    move v7, v6

    goto :goto_1

    :cond_1
    move v7, v5

    .line 97
    .local v7, "isVoLteEnabled":Z
    :goto_1
    const-string v8, "RegiGvnCtc"

    if-nez v4, :cond_2

    .line 98
    const-string v5, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 100
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    return-object v5

    .line 104
    :cond_2
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->getVoiceTechType(I)I

    move-result v9

    if-eqz v9, :cond_3

    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 105
    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v9

    const/16 v10, 0x12

    if-eq v9, v10, :cond_3

    .line 106
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Volte : OFF, RAT : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 108
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    return-object v5

    .line 111
    :cond_3
    const-string v9, "by switch and DM + service "

    if-eqz v7, :cond_6

    .line 112
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v10

    array-length v11, v10

    move v12, v5

    :goto_2
    if-ge v12, v11, :cond_6

    aget-object v13, v10, v12

    .line 113
    .local v13, "service":Ljava/lang/String;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v14

    if-ne v14, v6, :cond_4

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 114
    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v6, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 115
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v8, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-interface {v1, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 118
    :cond_4
    const-string v14, "mmtel"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 119
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v15, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v15

    invoke-virtual {v14, v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 112
    .end local v13    # "service":Ljava/lang/String;
    :cond_5
    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 125
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v10

    .line 126
    .local v10, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v11, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 127
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    :goto_4
    if-ge v5, v12, :cond_8

    aget-object v13, v11, v5

    .line 128
    .restart local v13    # "service":Ljava/lang/String;
    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v14

    if-ne v14, v6, :cond_7

    iget-object v14, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mContext:Landroid/content/Context;

    iget-object v15, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 129
    invoke-virtual {v15}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v15

    invoke-static {v14, v13, v6, v15}, Lcom/sec/internal/ims/config/DmConfigHelper;->readSwitch(Landroid/content/Context;Ljava/lang/String;ZI)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 130
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v8, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    invoke-interface {v1, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 127
    .end local v13    # "service":Ljava/lang/String;
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 136
    :cond_8
    const/16 v5, 0xd

    move/from16 v6, p2

    if-ne v6, v5, :cond_9

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 137
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v5

    const/16 v8, 0xb

    if-ne v5, v8, :cond_9

    .line 138
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 139
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    .line 140
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 141
    return-object v1

    .line 145
    :cond_9
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 146
    const-string v5, "mmtel-video"

    const-string v8, "Temp SIM swapped"

    invoke-virtual {v0, v2, v5, v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 150
    :cond_a
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b

    .line 151
    invoke-interface {v2, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 154
    :cond_b
    return-object v2
.end method

.method protected getWaitTime()I
    .locals 6

    .line 235
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mFailureCounter:I

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegRetryTime:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 236
    .local v0, "currentRetryTimer":I
    const/4 v1, 0x0

    .line 237
    .local v1, "random":I
    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    .line 238
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x402e000000000000L    # 15.0

    mul-double/2addr v2, v4

    double-to-int v1, v2

    .line 240
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegRetryTime:[I

    aget v2, v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method public isReadyToRegister(I)Z
    .locals 7
    .param p1, "rat"    # I

    .line 175
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 176
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 177
    return v1

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnCtc"

    if-ne v0, v2, :cond_1

    .line 181
    const-string v0, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    return v3

    .line 183
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_2

    .line 184
    const-string v0, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    return v3

    .line 188
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ims"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 190
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->hasCall()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 195
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    const-string v5, "DSDS_DI"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 197
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    sget v6, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne v5, v6, :cond_4

    sget v5, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    goto :goto_0

    :cond_4
    sget v5, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    .line 196
    :goto_0
    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_6

    .line 199
    const-string v0, "isReadyToRegister: another slot\'s call state is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    return v3

    .line 191
    :cond_5
    :goto_1
    const-string v0, "isReadyToRegister: call state is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    return v3

    .line 204
    :cond_6
    const/16 v0, 0x12

    if-eq p1, v0, :cond_7

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 205
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 206
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->allowRoaming()Z

    move-result v5

    if-nez v5, :cond_7

    .line 207
    const-string v0, "isReadyToRegister: roaming is not allowed."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 209
    return v3

    .line 213
    :cond_7
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v5

    if-eqz v5, :cond_8

    return v1

    .line 215
    :cond_8
    if-eq p1, v0, :cond_9

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 216
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->getVoiceTechType(I)I

    move-result v0

    if-eqz v0, :cond_9

    .line 217
    const-string v0, "isReadyToRegister: volte disabled"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 219
    return v3

    .line 222
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v5, 0x31

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 223
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 224
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_a

    .line 225
    const-string v0, "isReadyToRegister: networkModeChangeTimer Running."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_NW_MODE_CHANGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 227
    return v3

    .line 230
    :cond_a
    return v1
.end method

.method public notifyVoLteOnOffToRil(Z)V
    .locals 4
    .param p1, "enabled"    # Z

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyVoLteOnOffToRil: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnCtc"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 277
    .local v0, "eutranValue":Landroid/content/ContentValues;
    const-string/jumbo v1, "voice_domain_pref_eutran"

    if-eqz p1, :cond_0

    .line 279
    const/4 v2, 0x3

    .line 280
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 279
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 283
    :cond_0
    const/4 v2, 0x1

    .line 284
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 283
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 286
    :goto_0
    const-string v1, "content://com.sec.ims.settings/global"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "simslot"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 287
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    .line 288
    .local v1, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 289
    return-void
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 69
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

    const-string v1, "RegiGvnCtc"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    .line 71
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mCurPcscfIpIdx:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mCurPcscfIpIdx:I

    .line 72
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mCurPcscfIpIdx:I

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mNumOfPcscfIp:I

    if-lt v0, v3, :cond_0

    .line 73
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mCurPcscfIpIdx:I

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "call state changed"

    invoke-interface {v0, v1, v2, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_0

    .line 77
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_2

    .line 78
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mHasVoLteCall:Z

    .line 79
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->isDeregisterWithVoPSNeeded()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 80
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v2, 0x48

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "SERVICE NOT AVAILABLE"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_0

    .line 84
    :cond_2
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 86
    :cond_3
    :goto_0
    return-void
.end method

.method public onDeregistrationDone(Z)V
    .locals 4
    .param p1, "requested"    # Z

    .line 263
    if-eqz p1, :cond_0

    .line 264
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    if-nez v0, :cond_0

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->getVoiceTechType(I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 266
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 267
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v2, 0x83

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 271
    :cond_0
    return-void
.end method

.method public onRegistrationDone()V
    .locals 1

    .line 257
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onRegistrationDone()V

    .line 258
    const-string v0, "Registered"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->stopTimsTimer(Ljava/lang/String;)V

    .line 259
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 3
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 159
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

    const-string v1, "RegiGvnCtc"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    const-string/jumbo v0, "smsip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 162
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v2, 0x198

    if-eq v0, v2, :cond_0

    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v2, 0x2c4

    if-ne v0, v2, :cond_1

    .line 163
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SMS error : mCurPcscfIpIdx="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mNumOfPcscfIp="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mNumOfPcscfIp:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->removeCurrentPcscfAndInitialRegister(Z)V

    .line 170
    :cond_1
    return-object p2

    .line 168
    :cond_2
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v0

    return-object v0
.end method

.method public onVolteSettingChanged()V
    .locals 0

    .line 293
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->updateEutranValues()V

    .line 294
    return-void
.end method

.method public startTimsTimer(Ljava/lang/String;)V
    .locals 4
    .param p1, "reason"    # Ljava/lang/String;

    .line 298
    const/4 v0, 0x0

    .line 299
    .local v0, "mTimsTimer":I
    const v0, 0xb2390

    .line 300
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->startTimsEstablishTimer(Lcom/sec/internal/ims/imsservice/RegisterTask;JLjava/lang/String;)V

    .line 301
    return-void
.end method

.method public stopTimsTimer(Ljava/lang/String;)V
    .locals 0
    .param p1, "reason"    # Ljava/lang/String;

    .line 305
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCtc;->stopTimsEstablishTimer(Ljava/lang/String;)V

    .line 306
    return-void
.end method
