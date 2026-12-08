.class public Lcom/sec/internal/ims/volte2/ImsEmergencySession;
.super Lcom/sec/internal/ims/volte2/ImsCallSession;
.source "ImsEmergencySession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;
    }
.end annotation


# static fields
.field private static final CAN_INVITE_TILL_180RINGING_ECALL_FAIL_TIMER:I = 0x9

.field private static final LOG_TAG:Ljava/lang/String; = "ImsEmergencySession"

.field private static final SIMMOBILITY_LTEE911_FAIL_TIMER:I = 0xa

.field private static final TMOBILE_GER_INVITE_TILL_180RINGING_ECALL_FAIL_TIMER:I = 0xa

.field private static final TMOUS_INVITE_TILL_18X_ECALL_FAIL_TIMER:I = 0x19


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "profile"    # Lcom/sec/ims/volte2/data/CallProfile;
    .param p3, "looper"    # Landroid/os/Looper;
    .param p4, "module"    # Lcom/sec/internal/ims/volte2/IVolteServiceModule;

    .line 1046
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/volte2/ImsCallSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V

    .line 1047
    invoke-virtual {p2}, Lcom/sec/ims/volte2/data/CallProfile;->getPhoneId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->setPhoneId(I)V

    .line 1048
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    .line 48
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->hasInProgressEmergencyTask()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    .line 48
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getEmergencyUa()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1600(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    .line 48
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->needRemoveTimerOn18X()Z

    move-result v0

    return v0
.end method

.method static synthetic access$2400(Lcom/sec/internal/ims/volte2/ImsEmergencySession;I)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession;
    .param p1, "x1"    # I

    .line 48
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->isNoNextPcscf(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/ims/ImsRegistration;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    .line 48
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getIMSRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/volte2/ImsEmergencySession;)Lcom/sec/ims/ImsRegistration;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsEmergencySession;

    .line 48
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getEmergencyRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method private getEmergencyRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 10

    .line 966
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v0, :cond_6

    .line 967
    const/4 v0, 0x0

    .line 969
    .local v0, "imsPdnSupport":Z
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v3, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 970
    .local v1, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    const/16 v2, 0xb

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 971
    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v4

    if-ne v4, v2, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    move v0, v4

    .line 974
    :cond_1
    iget v4, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 975
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v5, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v5

    array-length v6, v5

    :goto_1
    if-ge v3, v6, :cond_6

    aget-object v7, v5, v3

    .line 976
    .local v7, "r":Lcom/sec/ims/ImsRegistration;
    iget v8, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v9

    if-eq v8, v9, :cond_2

    .line 977
    goto :goto_2

    .line 980
    :cond_2
    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v8

    if-nez v8, :cond_5

    if-eqz v0, :cond_4

    .line 981
    invoke-virtual {v7}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v8

    if-ne v8, v2, :cond_4

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VODAFONE_UK:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->H3G_DK:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v8, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TELENOR_DK:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v8, :cond_4

    :cond_3
    goto :goto_3

    .line 975
    .end local v7    # "r":Lcom/sec/ims/ImsRegistration;
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 983
    .restart local v7    # "r":Lcom/sec/ims/ImsRegistration;
    :cond_5
    :goto_3
    return-object v7

    .line 987
    .end local v0    # "imsPdnSupport":Z
    .end local v1    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    .end local v4    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v7    # "r":Lcom/sec/ims/ImsRegistration;
    :cond_6
    const/4 v0, 0x0

    return-object v0
.end method

.method private getEmergencyUa()Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 3

    .line 1076
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 1077
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1079
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    if-eqz v0, :cond_0

    .line 1080
    const/16 v1, 0xf

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentOnPdn(II)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1

    .line 1083
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method private getIMSRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 3

    .line 991
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v0, :cond_0

    .line 992
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    if-lez v1, :cond_0

    aget-object v0, v0, v2

    .line 993
    .local v0, "r":Lcom/sec/ims/ImsRegistration;
    return-object v0

    .line 996
    .end local v0    # "r":Lcom/sec/ims/ImsRegistration;
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private hasInProgressEmergencyTask()Z
    .locals 4

    .line 1105
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v0, :cond_0

    .line 1106
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    .line 1107
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEmergencyGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v0

    .line 1108
    .local v0, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v0, :cond_0

    .line 1109
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getRegisterTask()Lcom/sec/internal/ims/imsservice/RegisterTask;

    move-result-object v1

    .line 1110
    .local v1, "emergencyTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    if-eqz v1, :cond_0

    .line 1111
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "emergency Task status : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ImsEmergencySession"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1112
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v2, v3, :cond_0

    .line 1113
    const/4 v2, 0x1

    return v2

    .line 1118
    .end local v0    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .end local v1    # "emergencyTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private isNoNextPcscf(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 1091
    const/4 v0, 0x0

    .line 1093
    .local v0, "ret":Z
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v1, :cond_0

    .line 1094
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    .line 1095
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEmergencyGovernor(I)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v1

    .line 1096
    .local v1, "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    if-eqz v1, :cond_0

    .line 1097
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->isNoNextPcscf()Z

    move-result v0

    .line 1100
    .end local v1    # "governor":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TMO_E911 isNoNextPcscf = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ImsEmergencySession"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    return v0
.end method

.method private needRemoveTimerOn18X()Z
    .locals 6

    .line 1122
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x4

    new-array v2, v2, [Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELENOR_NORWAY:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v2, v1

    const/4 v3, 0x2

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    aput-object v5, v2, v3

    const/4 v3, 0x3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VODAFONE_NETHERLAND:Lcom/sec/internal/ims/util/Mno;

    aput-object v5, v2, v3

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1126
    :cond_0
    return v4

    .line 1123
    :cond_1
    :goto_0
    const-string v0, "ImsEmergencySession"

    const-string v2, "VZW/KOR/TEL_NO/TEN_NO/VF_NL want E911 Timer removed if 180 / 183 received"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1124
    return v1
.end method


# virtual methods
.method protected getLte911Fail()I
    .locals 4

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mContext:Landroid/content/Context;

    .line 58
    const/16 v1, 0x14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getPhoneId()I

    move-result v2

    .line 57
    const-string v3, "omadm/./3GPP_IMS/T_LTE_911_FAIL"

    invoke-static {v0, v3, v1, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method protected getLte911FailFromGlobalSettings()I
    .locals 6

    .line 67
    const/4 v0, 0x0

    .line 68
    .local v0, "isSimMoblity":Z
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v3, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 69
    .local v1, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v1, :cond_0

    .line 70
    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getSimMobility()Z

    move-result v0

    .line 73
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mContext:Landroid/content/Context;

    .line 74
    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getPhoneId()I

    move-result v3

    const/16 v4, 0xa

    const-string/jumbo v5, "t_lte_911_fail"

    invoke-static {v2, v3, v5, v4}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v2

    .line 76
    .local v2, "lte911Fail":I
    if-eqz v0, :cond_1

    .line 77
    if-le v2, v4, :cond_1

    .line 78
    const-string v3, "ImsEmergencySession"

    const-string v4, "Mobility Status, change Lte911Fail timer"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    const/16 v2, 0xa

    .line 82
    :cond_1
    return v2
.end method

.method protected getOriginatingUri()Lcom/sec/ims/util/ImsUri;
    .locals 10

    .line 1001
    iget v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1002
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 1004
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getEmergencyRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v2

    .line 1005
    .local v2, "regInfo":Lcom/sec/ims/ImsRegistration;
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getIMSRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 1007
    .local v3, "IMSRegInfo":Lcom/sec/ims/ImsRegistration;
    const-string v4, "ImsEmergencySession"

    if-nez v2, :cond_4

    .line 1008
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    const/4 v6, 0x0

    if-ne v1, v5, :cond_2

    .line 1009
    const-string v5, "getOriginatingUri: emergency call without registration."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1010
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getDerivedImpu()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    :goto_1
    return-object v6

    .line 1011
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v5

    if-eqz v5, :cond_3

    if-nez v3, :cond_3

    .line 1012
    const-string v5, "getOriginatingUri: emergency call without SIM"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1013
    const-string/jumbo v4, "sip:anonymous@anonymous.invalid"

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    return-object v4

    .line 1016
    :cond_3
    const-string v5, "getOriginatingUri: No emergency registration. Use IMEI-based preferred-ID"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1018
    return-object v6

    .line 1025
    :cond_4
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getRegisteredImpu()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 1026
    .local v5, "ou":Lcom/sec/ims/util/ImsUri;
    sget-object v6, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v6, :cond_7

    .line 1027
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_8

    .line 1028
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getImpuList()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/NameAddr;

    .line 1029
    .local v7, "addr":Lcom/sec/ims/util/NameAddr;
    invoke-virtual {v7}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v8

    sget-object v9, Lcom/sec/ims/util/ImsUri$UriType;->TEL_URI:Lcom/sec/ims/util/ImsUri$UriType;

    invoke-virtual {v8, v9}, Lcom/sec/ims/util/ImsUri$UriType;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 1030
    const-string v6, "getOriginatingUri: Found Tel-URI"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1031
    invoke-virtual {v7}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    .line 1032
    .end local v5    # "ou":Lcom/sec/ims/util/ImsUri;
    .local v4, "ou":Lcom/sec/ims/util/ImsUri;
    move-object v5, v4

    goto :goto_3

    .line 1034
    .end local v4    # "ou":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "addr":Lcom/sec/ims/util/NameAddr;
    .restart local v5    # "ou":Lcom/sec/ims/util/ImsUri;
    :cond_5
    goto :goto_2

    :cond_6
    :goto_3
    goto :goto_4

    .line 1037
    :cond_7
    const-string v6, "getOriginatingUri: emergency call with registration."

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1038
    invoke-virtual {v2}, Lcom/sec/ims/ImsRegistration;->getPreferredImpu()Lcom/sec/ims/util/NameAddr;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/util/NameAddr;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 1041
    :cond_8
    :goto_4
    return-object v5
.end method

.method public getRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 1

    .line 962
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getEmergencyRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v0

    return-object v0
.end method

.method protected getWlan911Fail()I
    .locals 4

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mContext:Landroid/content/Context;

    .line 63
    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->getPhoneId()I

    move-result v2

    .line 62
    const-string v3, "omadm/./3GPP_IMS/TWLAN_911_CALLFAIL_TIMER"

    invoke-static {v0, v3, v1, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public init(Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;Lcom/sec/internal/ims/imsservice/IRegistrationManager;)V
    .locals 4
    .param p1, "stackIf"    # Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;
    .param p2, "rm"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 1052
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    .line 1053
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 1055
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mVolteSvcIntf:Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mVolteStackEventHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/intf/IVolteServiceInterface;->registerForCallStateEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1057
    new-instance v0, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mLooper:Landroid/os/Looper;

    const-string v2, "EmergencyCallStateMachine"

    invoke-direct {v0, p0, v2, v1}, Lcom/sec/internal/ims/volte2/ImsEmergencySession$EmergencyCallStateMachine;-><init>(Lcom/sec/internal/ims/volte2/ImsEmergencySession;Ljava/lang/String;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    .line 1058
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->init()V

    .line 1059
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMediaController:Lcom/sec/internal/ims/volte2/util/IImsMediaController;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/volte2/util/IImsMediaController;->registerForMediaEvent(Lcom/sec/internal/ims/volte2/ImsCallSession;)V

    .line 1061
    const-string v0, "ImsEmergencySession"

    const-string/jumbo v1, "start EmergencyCallStateMachine"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1062
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->smCallStateMachine:Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession$CallStateMachine;->start()V

    .line 1065
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    if-eqz v0, :cond_0

    .line 1066
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistration:Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v0}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    .line 1068
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v2, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 1069
    .local v0, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v0, :cond_1

    .line 1070
    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 1073
    .end local v0    # "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    :cond_1
    :goto_0
    return-void
.end method

.method protected isEmergencyAvailable()Z
    .locals 5

    .line 86
    const/4 v0, 0x1

    .line 87
    .local v0, "isEmergencyAvailable":Z
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mRegistrationManager:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget v2, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    sget-object v3, Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;->EMERGENCY:Lcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getImsProfile(ILcom/sec/ims/settings/ImsProfile$PROFILE_TYPE;)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 88
    .local v1, "emergencyProfile":Lcom/sec/ims/settings/ImsProfile;
    const/16 v2, 0xd

    .line 90
    .local v2, "currentNetworkType":I
    if-eqz v1, :cond_1

    .line 91
    iget-object v3, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mCallProfile:Lcom/sec/ims/volte2/data/CallProfile;

    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getEmergemcyRat()Ljava/lang/String;

    move-result-object v3

    const-string v4, "VoWIFI"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 92
    const/16 v3, 0x12

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    move v2, v3

    .line 93
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "networktype : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ImsEmergencySession"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getCommercializedProfile()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 95
    const-string v3, "mmtel"

    invoke-virtual {v1, v3, v2}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;I)Z

    move-result v3

    if-nez v3, :cond_2

    .line 96
    const/4 v0, 0x0

    .line 97
    const-string v3, "emergency service unavailable in current RAT"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 101
    :cond_1
    const/4 v0, 0x0

    .line 103
    :cond_2
    :goto_1
    return v0
.end method

.method protected setPhoneId(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 1087
    iput p1, p0, Lcom/sec/internal/ims/volte2/ImsEmergencySession;->mPhoneId:I

    .line 1088
    return-void
.end method
