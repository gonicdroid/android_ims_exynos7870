.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorIR92.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnIR92"


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 3
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 37
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 38
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ALTICE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    .line 39
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RegiGvnIR92"

    const-string v2, "Force to enable vocecall_type for ATL."

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 40
    const/4 v0, 0x0

    .line 41
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 40
    invoke-static {p5, v0, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 43
    :cond_0
    return-void
.end method


# virtual methods
.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 2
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

    .line 47
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v0, "RegiGvnIR92"

    const-string v1, "applyVoPsPolicy:"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    if-nez p1, :cond_0

    .line 50
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 53
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_1

    .line 54
    const-string v0, "mmtel"

    const-string v1, "applyVoPsPolicy"

    invoke-virtual {p0, p1, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 58
    :cond_1
    return-object p1
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 2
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

    .line 113
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->getVoiceTechType()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 114
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0x12

    if-eq v0, v1, :cond_0

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Volte : OFF, RAT : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnIR92"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 117
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 120
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->filterService(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public isReadyToRegister(I)Z
    .locals 6
    .param p1, "rat"    # I

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 64
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 65
    return v1

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnIR92"

    if-ne v0, v2, :cond_1

    .line 69
    const-string v0, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    return v3

    .line 71
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_2

    .line 72
    const-string v0, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    return v3

    .line 76
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ims"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 77
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_3

    .line 78
    const-string v0, "isReadyToRegister: call state is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    return v3

    .line 82
    :cond_3
    const/16 v0, 0x12

    if-eq p1, v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 83
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v5

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 84
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->allowRoaming()Z

    move-result v0

    if-nez v0, :cond_4

    .line 85
    const-string v0, "isReadyToRegister: roaming is not allowed."

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 87
    return v3

    .line 91
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v0

    if-eqz v0, :cond_5

    return v1

    .line 93
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v5, 0x31

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 94
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 95
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v5, :cond_6

    .line 96
    const-string v0, "isReadyToRegister: networkModeChangeTimer Running."

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_NW_MODE_CHANGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 98
    return v3

    .line 101
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v5, 0x85

    invoke-interface {v0, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 102
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 103
    const-string/jumbo v0, "stopPdn would be called soon. Skip IMS registration"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    return v3

    .line 107
    :cond_7
    return v1
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 124
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 125
    const-string v0, "SERVICE_OPTION_NOT_SUBSCRIBED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 126
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 127
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    .line 128
    const-string v0, "RegiGvnIR92"

    const-string/jumbo v1, "send ImsNotAvailable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorIR92;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 131
    :cond_0
    return-void
.end method
