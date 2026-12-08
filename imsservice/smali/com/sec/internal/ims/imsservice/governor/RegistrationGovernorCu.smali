.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorCu.java"


# static fields
.field private static final DELAYED_DEREGISTER_TIMER:I = 0xf

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnCu"

.field private static final delayedDeregister:I = 0x80


# instance fields
.field private mAllPcscfOver:Z

.field private mCallStatus:I

.field private mDelayedDeregisterTimerRunning:Z


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 1
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 48
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mDelayedDeregisterTimerRunning:Z

    .line 44
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mAllPcscfOver:Z

    .line 45
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCallStatus:I

    .line 49
    return-void
.end method

.method private getCallStatus()I
    .locals 1

    .line 332
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCallStatus:I

    return v0
.end method

.method private isDeregisterWithRATNeeded()Z
    .locals 4

    .line 259
    const/4 v0, 0x0

    .line 260
    .local v0, "result":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v1

    .line 262
    .local v1, "rat":I
    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    const/16 v2, 0x12

    if-eq v1, v2, :cond_0

    .line 264
    const/4 v0, 0x1

    .line 267
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isDeregisterWithRATNeeded ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiGvnCu"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    return v0
.end method

.method private isDeregisterWithVoPSNeeded()Z
    .locals 3

    .line 247
    const/4 v0, 0x0

    .line 249
    .local v0, "result":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v2, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 250
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    .line 251
    const/4 v0, 0x1

    .line 254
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

    const-string v2, "RegiGvnCu"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    return v0
.end method

.method private setCallStatus(I)V
    .locals 0
    .param p1, "callStatus"    # I

    .line 336
    iput p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCallStatus:I

    .line 337
    return-void
.end method

.method private setDelayedDeregisterTimerRunning(Z)V
    .locals 2
    .param p1, "value"    # Z

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDelayedDeregisterTimerRunning ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnCu"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mDelayedDeregisterTimerRunning:Z

    .line 293
    return-void
.end method


# virtual methods
.method public isDelayedDeregisterTimerRunning()Z
    .locals 3

    .line 278
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    const-string v1, "RegiGvnCu"

    if-nez v0, :cond_1

    .line 279
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->getCallStatus()I

    move-result v0

    if-eqz v0, :cond_1

    .line 280
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithVoPSNeeded()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithRATNeeded()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 281
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eqz v0, :cond_1

    .line 282
    :cond_0
    const-string v0, "isDelayedDeregisterTimerRunning: Timer will start soon. return true."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    const/4 v0, 0x1

    return v0

    .line 286
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDelayedDeregisterTimerRunning ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mDelayedDeregisterTimerRunning:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mDelayedDeregisterTimerRunning:Z

    return v0
.end method

.method public isReadyToRegister(I)Z
    .locals 6
    .param p1, "rat"    # I

    .line 76
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 77
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 78
    return v1

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnCu"

    if-ne v0, v2, :cond_1

    .line 82
    const-string v0, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    return v3

    .line 84
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_2

    .line 85
    const-string v0, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    return v3

    .line 89
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->getVoiceTechType()I

    move-result v0

    const-string v2, "ims"

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 90
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 91
    const-string v0, "isReadyToRegister: volte disabled"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 93
    return v3

    .line 96
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_4

    .line 98
    const-string v0, "isReadyToRegister: call state is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    return v3

    .line 102
    :cond_4
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    const-string v2, "DSDS_DI"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 104
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    sget v5, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne v2, v5, :cond_5

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    goto :goto_0

    :cond_5
    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    .line 103
    :goto_0
    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_6

    .line 106
    const-string v0, "isReadyToRegister: another slot\'s call state is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    return v3

    .line 111
    :cond_6
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDelayedDeregisterTimerRunning()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 112
    const-string v0, "isReadyToRegister: DelayedDeregisterTimer Running."

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithVoPSNeeded()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithRATNeeded()Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 114
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eqz v0, :cond_7

    goto :goto_1

    .line 119
    :cond_7
    const-string v0, "isReadyToRegister: LTE attached. Delete DelayedDeregisterTimer."

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->onDelayedDeregister()V

    goto :goto_2

    .line 115
    :cond_8
    :goto_1
    return v3

    .line 125
    :cond_9
    :goto_2
    return v1
.end method

.method public isThrottled()Z
    .locals 4

    .line 324
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mIsPermanentStopped:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mAllPcscfOver:Z

    if-nez v0, :cond_1

    iget-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegiAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public onDelayedDeregister()V
    .locals 3

    .line 297
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDelayedDeregisterTimerRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 298
    return-void

    .line 301
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDelayedDeregister : delete DelayedDeregisterTimer. mState ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnCu"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->setDelayedDeregisterTimerRunning(Z)V

    .line 304
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_1

    .line 307
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->addPendingUpdateRegistration(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    goto :goto_1

    .line 308
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_4

    .line 309
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithVoPSNeeded()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithRATNeeded()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 312
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_1

    .line 310
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_1

    .line 315
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 317
    :goto_1
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 7
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mIsPermanentStopped "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnCu"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", fail count : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mFailureCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 137
    if-gez p2, :cond_0

    .line 138
    const/4 p2, 0x0

    .line 141
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const-wide/16 v3, 0x3e8

    if-nez v0, :cond_c

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 142
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 143
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 155
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mFailureCounter:I

    const/4 v5, 0x1

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mFailureCounter:I

    .line 156
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurPcscfIpIdx:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurPcscfIpIdx:I

    .line 158
    invoke-static {p1}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 160
    const-string v0, "onRegistrationError: Permanently prohibited."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mIsPermanentStopped:Z

    .line 162
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    .line 163
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 164
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->resetPcscfList()V

    .line 166
    :cond_2
    return-void

    .line 167
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOT_FOUND:Lcom/sec/ims/util/SipError;

    .line 168
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->BAD_REQUEST:Lcom/sec/ims/util/SipError;

    .line 169
    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    .line 182
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->EMPTY_PCSCF:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 183
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v2, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 185
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->getWaitTime()I

    move-result p2

    .line 186
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegiAt:J

    .line 187
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->startRetryTimer(J)V

    .line 188
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRetryAfter:I

    .line 189
    return-void

    .line 190
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 191
    const-string v0, "onRegistrationError: stack crashed."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v5, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 193
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 194
    return-void

    .line 170
    :cond_6
    :goto_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mNumOfPcscfIp:I

    if-ne v0, v1, :cond_9

    .line 171
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 172
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-nez v0, :cond_9

    .line 173
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 174
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0x12

    if-eq v0, v1, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 175
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    sget v6, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne v1, v6, :cond_7

    sget v1, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    goto :goto_1

    :cond_7
    sget v1, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    :goto_1
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-nez v0, :cond_9

    .line 176
    :cond_8
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mAllPcscfOver:Z

    .line 177
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 178
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->resetPcscfList()V

    .line 179
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 197
    :cond_9
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_a

    .line 198
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurPcscfIpIdx:I

    .line 201
    :cond_a
    if-nez p2, :cond_b

    .line 202
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->getWaitTime()I

    move-result p2

    .line 205
    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegiAt:J

    .line 206
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->startRetryTimer(J)V

    .line 207
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRetryAfter:I

    goto :goto_4

    .line 144
    :cond_c
    :goto_2
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mFailureCounter:I

    .line 145
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurPcscfIpIdx:I

    .line 146
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 147
    const/16 p2, 0x80

    goto :goto_3

    .line 149
    :cond_d
    const/4 p2, 0x1

    .line 151
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegiAt:J

    .line 152
    int-to-long v0, p2

    mul-long/2addr v0, v3

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->startRetryTimer(J)V

    .line 153
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRetryAfter:I

    .line 209
    :goto_4
    return-void
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 8
    .param p1, "callState"    # I

    .line 213
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->setCallStatus(I)V

    .line 214
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->getCallStatus()I

    move-result v0

    const-string v1, "RegiGvnCu"

    const-string v2, "ims"

    const/4 v3, 0x1

    if-nez v0, :cond_3

    .line 215
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v4, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 216
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v3

    .line 218
    .local v0, "isProperState":Z
    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    if-eqz v0, :cond_3

    .line 219
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithVoPSNeeded()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDeregisterWithRATNeeded()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 220
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v4

    iget-boolean v4, v4, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eqz v4, :cond_3

    .line 221
    :cond_2
    const-string/jumbo v4, "onTelephonyCallStatusChanged: delayedDeregisterTimer 15 seconds start"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->setDelayedDeregisterTimerRunning(Z)V

    .line 225
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v6, 0x80

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v5

    const-wide/16 v6, 0x3a98

    invoke-interface {v4, v5, v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 237
    .end local v0    # "isProperState":Z
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->getCallStatus()I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 238
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v4, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 239
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 240
    const-string/jumbo v0, "onTelephonyCallStatusChanged: deregister due to cs call"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 242
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v2, "call state changed"

    invoke-interface {v0, v1, v3, v3, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 244
    :cond_4
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 3
    .param p1, "releaseCase"    # I

    .line 53
    const-string v0, "RegiGvnCu"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    .line 54
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->isDelayedDeregisterTimerRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 55
    const-string/jumbo v2, "releaseThrottle: delete DelayedDeregisterTimer on fligt mode"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->setDelayedDeregisterTimerRunning(Z)V

    .line 58
    :cond_0
    const-string/jumbo v2, "releaseThrottle: RELEASE_AIRPLANEMODE_ON"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mIsPermanentStopped:Z

    .line 60
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mAllPcscfOver:Z

    goto :goto_0

    .line 61
    :cond_1
    const/4 v2, 0x4

    if-ne p1, v2, :cond_2

    .line 62
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mIsPermanentStopped:Z

    .line 63
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mAllPcscfOver:Z

    .line 64
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mCurImpu:I

    goto :goto_0

    .line 65
    :cond_2
    if-nez p1, :cond_3

    .line 66
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mIsPermanentStopped:Z

    .line 69
    :cond_3
    :goto_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mIsPermanentStopped:Z

    if-nez v1, :cond_4

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "releaseThrottle: case by "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :cond_4
    return-void
.end method

.method public resetAllPcscfChecked()V
    .locals 1

    .line 329
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorCu;->mAllPcscfOver:Z

    .line 330
    return-void
.end method
