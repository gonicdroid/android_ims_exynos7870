.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorEur.java"


# static fields
.field private static final DELAYED_DEREGISTER_TIMER:I = 0xa

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnEur"

.field private static final delayedDeregister:I = 0x80


# instance fields
.field private checkEndPcscfList:Z

.field private mAECModule:Lcom/sec/internal/ims/aec/AECModule;

.field private mCallStatus:I

.field private mCountryCode:Ljava/lang/String;

.field private mDelayedDeregisterTimerRunning:Z

.field private mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

.field private mLastPcscfList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPcscfRetryTimeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mRegiRetryLimit:I


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 4
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 84
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mLastPcscfList:Ljava/util/List;

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiRetryLimit:I

    .line 74
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mDelayedDeregisterTimerRunning:Z

    .line 75
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCallStatus:I

    .line 79
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->checkEndPcscfList:Z

    .line 80
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfRetryTimeMap:Ljava/util/Map;

    .line 86
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "RegiGvnEur"

    const-string v3, "Register : ShutdownEventReceiver"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 88
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x4

    new-array v2, v2, [Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v2, v0

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x1

    aput-object v0, v2, v3

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x2

    aput-object v0, v2, v3

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x3

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->updateEutranValues()V

    .line 91
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 92
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getAECModule()Lcom/sec/internal/ims/aec/AECModule;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mAECModule:Lcom/sec/internal/ims/aec/AECModule;

    .line 93
    return-void
.end method

.method private blockDeregisterDuringSRVCC()Z
    .locals 6

    .line 1108
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/16 v1, 0x8

    new-array v1, v1, [Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DNA_FINLAND:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VIP_SERBIA:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x3

    aput-object v2, v1, v5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SPAIN:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x4

    aput-object v2, v1, v5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELE2_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x5

    aput-object v2, v1, v5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE_CROATIA:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x6

    aput-object v2, v1, v5

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->A1_BULGARIA:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x7

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1109
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ims"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1110
    return v4

    .line 1112
    :cond_0
    return v3
.end method

.method private countryInfoLoaded()Ljava/lang/String;
    .locals 3

    .line 1051
    const-string v0, ""

    .line 1054
    .local v0, "countryCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v1

    .line 1055
    .local v1, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v1, :cond_0

    .line 1056
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1057
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v2

    iget-object v0, v2, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    .line 1060
    :cond_0
    return-object v0
.end method

.method private forbiddenErrorHandling(II)I
    .locals 8
    .param p1, "retryAfter"    # I
    .param p2, "phoneId"    # I

    .line 1117
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v1, 0x4

    new-array v2, v1, [Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE_MOLDOVA:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->BOG:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->UPC_CH:Lcom/sec/internal/ims/util/Mno;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SPAIN:Lcom/sec/internal/ims/util/Mno;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    const-string v2, "RegiGvnEur"

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_0

    if-lez p1, :cond_0

    goto/16 :goto_1

    .line 1122
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    new-array v1, v1, [Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE_SPAIN:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v4

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v6

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELENOR_DK:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v7

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_0

    .line 1125
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 1126
    invoke-interface {v0, p2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_2

    .line 1127
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->countryInfoLoaded()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gb"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    if-nez p1, :cond_2

    .line 1130
    const p1, 0x15180

    goto :goto_2

    .line 1131
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    new-array v1, v7, [Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v4

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->EE:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v5

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->EE_ESN:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v6

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 1132
    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->checkEmergencyInProgress(I)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1133
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_3

    .line 1134
    const-string v0, "onRegistrationError: No need permant fail in emergency registering"

    invoke-static {v2, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1136
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1137
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->resetPcscfList()V

    goto :goto_2

    .line 1139
    :cond_3
    const-string v0, "onRegistrationError: Permanently prohibited."

    invoke-static {v2, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1140
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    .line 1141
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_6

    .line 1142
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1143
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->resetPcscfList()V

    goto :goto_2

    .line 1123
    :cond_4
    :goto_0
    const-string v0, "onRegistrationError: Retry to next PCSCF address in case 403 Forbidden"

    invoke-static {v2, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_2

    .line 1119
    :cond_5
    :goto_1
    const-string v0, "onRegistrationError: Retry to same PCSCF address in case 403 Forbidden"

    invoke-static {v2, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1121
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 1146
    :cond_6
    :goto_2
    return p1
.end method

.method private getActualWaitTime()I
    .locals 4

    .line 719
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getWaitTime()I

    move-result v0

    .line 720
    .local v0, "wait":I
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v1

    div-int/lit8 v2, v0, 0x2

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(II)I

    move-result v0

    .line 721
    return v0
.end method

.method private getCallStatus()I
    .locals 1

    .line 955
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCallStatus:I

    return v0
.end method

.method private isDataAllowed()Z
    .locals 7

    .line 1175
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "data_roaming"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1176
    .local v0, "isDataRoamingOn":Z
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v3

    .line 1177
    .local v3, "isDataOn":Z
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v4}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v4

    .line 1178
    .local v4, "isRoaming":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isDataAllowed: isRoaming = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", isDataOn = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", isDataRoamingOn ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "RegiGvnEur"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1179
    if-eqz v3, :cond_1

    if-eqz v4, :cond_2

    :cond_1
    if-eqz v3, :cond_3

    if-eqz v4, :cond_3

    if-eqz v0, :cond_3

    :cond_2
    move v1, v2

    :cond_3
    return v1
.end method

.method private isDeregisterWithRATNeeded()Z
    .locals 6

    .line 893
    const/4 v0, 0x0

    .line 894
    .local v0, "result":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v1

    .line 896
    .local v1, "rat":I
    const/16 v2, 0xd

    if-eq v1, v2, :cond_0

    const/16 v2, 0x12

    if-eq v1, v2, :cond_0

    .line 898
    const/4 v0, 0x1

    .line 901
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RegiGvnEur["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isDeregisterWithRATNeeded ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    return v0
.end method

.method private isDeregisterWithVoPSNeeded()Z
    .locals 5

    .line 881
    const/4 v0, 0x0

    .line 883
    .local v0, "result":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v2, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 884
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    .line 885
    const/4 v0, 0x1

    .line 888
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegiGvnEur["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isDeregisterWithVoPSNeeded ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 889
    return v0
.end method

.method private isGlsEnabled(I)Z
    .locals 3
    .param p1, "phoneId"    # I

    .line 1010
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1012
    .local v0, "isEnableGls":Ljava/lang/Boolean;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    .line 1013
    const-string v2, "geolocPushAuth"

    invoke-static {v2, p1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 1012
    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1014
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 1017
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method private isLastPcscfAddr()Z
    .locals 2

    .line 1168
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNumOfPcscfIp:I

    if-lt v0, v1, :cond_0

    .line 1169
    const/4 v0, 0x1

    return v0

    .line 1171
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private setCallStatus(I)V
    .locals 0
    .param p1, "callStatus"    # I

    .line 959
    iput p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCallStatus:I

    .line 960
    return-void
.end method

.method private setDelayedDeregisterTimerRunning(Z)V
    .locals 4
    .param p1, "value"    # Z

    .line 924
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setDelayedDeregisterTimerRunning ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mDelayedDeregisterTimerRunning:Z

    .line 926
    return-void
.end method

.method private timeoutHandling(II)I
    .locals 4
    .param p1, "retryAfter"    # I
    .param p2, "phoneId"    # I

    .line 1150
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isLastPcscfAddr()Z

    move-result v0

    const-string v1, "RegiGvnEur"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v2, :cond_1

    .line 1151
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1152
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1153
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->resetPcscfList()V

    goto :goto_0

    .line 1155
    :cond_0
    const-string v0, "onRegistrationError: skip resetPcscfList."

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1158
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    if-nez p1, :cond_2

    .line 1161
    const-string v0, "onRegistrationError: Orange requirment,send Try register after timer F next PCSF address"

    invoke-static {v1, p2, v0}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 1162
    const/4 p1, 0x1

    .line 1164
    :cond_2
    return p1
.end method


# virtual methods
.method public allowRoaming()Z
    .locals 5

    .line 1090
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "]"

    const-string v3, "RegiGvnEur["

    if-eqz v0, :cond_0

    .line 1091
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "allowRoaming: Emergency profile. Return true."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1092
    return v1

    .line 1095
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->BTOP:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isAllowedOnRoaming()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1096
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->isInternationalRoaming(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1097
    const/4 v0, 0x0

    return v0

    .line 1099
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "allowRoaming: Domestic roaming. Return true."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    return v1

    .line 1104
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isAllowedOnRoaming()Z

    move-result v0

    return v0
.end method

.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 4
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

    .line 651
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 652
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 655
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_1

    .line 656
    return-object p1

    .line 659
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    const-string v2, "]"

    const-string v3, "RegiGvnEur["

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 660
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_2

    .line 661
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "not support VoPS, filtering mmtel, mmtel-video."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    const-string v0, "VoPS Off"

    const-string v1, "mmtel-video"

    invoke-virtual {p0, p1, v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 663
    const-string v1, "mmtel"

    invoke-virtual {p0, p1, v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 664
    return-object p1

    .line 667
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_3

    .line 668
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "by VoPS policy: remove all service"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 672
    :cond_3
    return-object p1
.end method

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

    .line 413
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 414
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 415
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    if-eqz p2, :cond_6

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 419
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 420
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

    .line 421
    .local v3, "pcscf":Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 422
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 424
    .end local v3    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 427
    :cond_3
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv4Address()Z

    move-result v2

    const-string v3, "]"

    const-string v4, "RegiGvnEur["

    if-eqz v2, :cond_5

    .line 428
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "ipv4"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 430
    .local v5, "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 431
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 433
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 435
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    .line 436
    return-object v0

    .line 416
    :cond_6
    :goto_2
    return-object v0
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 21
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

    .line 493
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 494
    .local v3, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 496
    .local v4, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 497
    .local v5, "phoneId":I
    iget-object v6, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    const-string v7, "ims"

    invoke-static {v6, v7, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    const/4 v8, 0x1

    if-ne v6, v8, :cond_0

    move v6, v8

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 499
    .local v6, "isImsEnabled":Z
    :goto_0
    iget-object v9, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    const-string/jumbo v10, "volte"

    invoke-static {v9, v10, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v8, :cond_1

    move v9, v8

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    .line 501
    .local v9, "isVoLteEnabled":Z
    :goto_1
    iget-object v10, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    const-string v11, "defaultmsgappinuse"

    invoke-static {v10, v11, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v8, :cond_2

    move v10, v8

    goto :goto_2

    :cond_2
    const/4 v10, 0x0

    .line 504
    .local v10, "isDefaultAppInUsed":Z
    :goto_2
    const-string v11, "RegiGvnEur"

    if-nez v6, :cond_3

    .line 505
    const-string v7, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v11, v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 506
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 507
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    return-object v7

    .line 510
    :cond_3
    const-string v12, "mmtel"

    if-eqz v9, :cond_7

    .line 511
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v13

    array-length v14, v13

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v14, :cond_6

    aget-object v7, v13, v15

    .line 512
    .local v7, "service":Ljava/lang/String;
    move-object/from16 v16, v4

    .end local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v16, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    invoke-static {v4, v7, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v8, :cond_4

    .line 513
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "by switch + service "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 514
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 516
    :cond_4
    invoke-virtual {v7, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 517
    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 511
    .end local v7    # "service":Ljava/lang/String;
    :cond_5
    :goto_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v4, v16

    const/4 v8, 0x1

    goto :goto_3

    .end local v16    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_6
    move-object/from16 v16, v4

    .end local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v16    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    goto :goto_5

    .line 510
    .end local v16    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_7
    move-object/from16 v16, v4

    .line 524
    .end local v4    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v16    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_5
    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->applyMpsSettings(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v3

    .line 526
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 528
    .local v4, "switchValue":Landroid/content/ContentValues;
    iget-object v7, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    .line 529
    invoke-interface/range {p1 .. p1}, Ljava/util/Set;->size()I

    move-result v8

    new-array v8, v8, [Ljava/lang/String;

    invoke-interface {v1, v8}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    .line 528
    invoke-static {v7, v8, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;[Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v4

    .line 531
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDataAllowed()Z

    move-result v7

    const/16 v8, 0x12

    if-nez v7, :cond_c

    if-eq v2, v8, :cond_c

    .line 532
    const-string v7, "Mobile off!"

    invoke-static {v11, v5, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 534
    if-eqz v4, :cond_b

    invoke-virtual {v4}, Landroid/content/ContentValues;->size()I

    move-result v7

    if-lez v7, :cond_b

    .line 535
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v7

    array-length v13, v7

    move-object/from16 v15, v16

    const/4 v14, 0x0

    .end local v16    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v15, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_6
    if-ge v14, v13, :cond_a

    aget-object v8, v7, v14

    .line 537
    .local v8, "service":Ljava/lang/String;
    invoke-virtual {v4, v8}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v16

    .line 539
    .local v16, "serviceSwitch":Ljava/lang/Integer;
    if-eqz v16, :cond_8

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v17, v6

    const/4 v6, 0x1

    .end local v6    # "isImsEnabled":Z
    .local v17, "isImsEnabled":Z
    if-ne v1, v6, :cond_9

    .line 540
    const-string v1, "MobileOff"

    invoke-virtual {v0, v15, v8, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v15

    goto :goto_7

    .line 539
    .end local v17    # "isImsEnabled":Z
    .restart local v6    # "isImsEnabled":Z
    :cond_8
    move/from16 v17, v6

    .line 535
    .end local v6    # "isImsEnabled":Z
    .end local v8    # "service":Ljava/lang/String;
    .end local v16    # "serviceSwitch":Ljava/lang/Integer;
    .restart local v17    # "isImsEnabled":Z
    :cond_9
    :goto_7
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    move/from16 v6, v17

    const/16 v8, 0x12

    goto :goto_6

    .end local v17    # "isImsEnabled":Z
    .restart local v6    # "isImsEnabled":Z
    :cond_a
    move/from16 v17, v6

    .end local v6    # "isImsEnabled":Z
    .restart local v17    # "isImsEnabled":Z
    goto :goto_9

    .line 534
    .end local v15    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v17    # "isImsEnabled":Z
    .restart local v6    # "isImsEnabled":Z
    .local v16, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_b
    move/from16 v17, v6

    .end local v6    # "isImsEnabled":Z
    .restart local v17    # "isImsEnabled":Z
    goto :goto_8

    .line 531
    .end local v17    # "isImsEnabled":Z
    .restart local v6    # "isImsEnabled":Z
    :cond_c
    move/from16 v17, v6

    .line 546
    .end local v6    # "isImsEnabled":Z
    .restart local v17    # "isImsEnabled":Z
    :goto_8
    move-object/from16 v15, v16

    .end local v16    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v15    # "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_9
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v1

    .line 547
    .local v1, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 549
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isGlsEnabled(I)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 550
    .local v6, "isEnableGls":Ljava/lang/Boolean;
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isEcEnabled(I)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    .line 552
    .local v7, "isEnableEc":Ljava/lang/Boolean;
    if-eqz v4, :cond_12

    invoke-virtual {v4}, Landroid/content/ContentValues;->size()I

    move-result v8

    if-lez v8, :cond_12

    .line 553
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v8

    array-length v13, v8

    const/4 v14, 0x0

    :goto_a
    if-ge v14, v13, :cond_11

    move-object/from16 v16, v1

    .end local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .local v16, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    aget-object v1, v8, v14

    .line 555
    .local v1, "service":Ljava/lang/String;
    invoke-virtual {v4, v1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v18

    .line 557
    .local v18, "serviceSwitch":Ljava/lang/Integer;
    if-eqz v18, :cond_f

    move-object/from16 v19, v4

    .end local v4    # "switchValue":Landroid/content/ContentValues;
    .local v19, "switchValue":Landroid/content/ContentValues;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v20, v8

    const/4 v8, 0x1

    if-ne v4, v8, :cond_10

    .line 558
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "by switch and DM + service "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 560
    const-string v4, "gls"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string/jumbo v8, "skip service "

    if-eqz v4, :cond_d

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_d

    .line 561
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " , isEnableGls is "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 563
    goto :goto_b

    .line 564
    :cond_d
    const-string v4, "ec"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_e

    .line 565
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " , isEnableEc is "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v11, v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 567
    goto :goto_b

    .line 569
    :cond_e
    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 557
    .end local v19    # "switchValue":Landroid/content/ContentValues;
    .restart local v4    # "switchValue":Landroid/content/ContentValues;
    :cond_f
    move-object/from16 v19, v4

    move-object/from16 v20, v8

    .line 553
    .end local v1    # "service":Ljava/lang/String;
    .end local v4    # "switchValue":Landroid/content/ContentValues;
    .end local v18    # "serviceSwitch":Ljava/lang/Integer;
    .restart local v19    # "switchValue":Landroid/content/ContentValues;
    :cond_10
    :goto_b
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, v16

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    goto/16 :goto_a

    .end local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v19    # "switchValue":Landroid/content/ContentValues;
    .local v1, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v4    # "switchValue":Landroid/content/ContentValues;
    :cond_11
    move-object/from16 v16, v1

    move-object/from16 v19, v4

    .end local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v4    # "switchValue":Landroid/content/ContentValues;
    .restart local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v19    # "switchValue":Landroid/content/ContentValues;
    goto :goto_c

    .line 552
    .end local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v19    # "switchValue":Landroid/content/ContentValues;
    .restart local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v4    # "switchValue":Landroid/content/ContentValues;
    :cond_12
    move-object/from16 v16, v1

    move-object/from16 v19, v4

    .end local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v4    # "switchValue":Landroid/content/ContentValues;
    .restart local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v19    # "switchValue":Landroid/content/ContentValues;
    goto :goto_c

    .line 547
    .end local v6    # "isEnableGls":Ljava/lang/Boolean;
    .end local v7    # "isEnableEc":Ljava/lang/Boolean;
    .end local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v19    # "switchValue":Landroid/content/ContentValues;
    .restart local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v4    # "switchValue":Landroid/content/ContentValues;
    :cond_13
    move-object/from16 v16, v1

    move-object/from16 v19, v4

    .line 575
    .end local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .end local v4    # "switchValue":Landroid/content/ContentValues;
    .restart local v16    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    .restart local v19    # "switchValue":Landroid/content/ContentValues;
    :goto_c
    const/16 v1, 0xd

    const/16 v4, 0xb

    if-ne v2, v1, :cond_14

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 576
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v1

    if-ne v1, v4, :cond_14

    .line 577
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 578
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    .line 579
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 580
    return-object v3

    .line 584
    :cond_14
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getVoiceTechType(I)I

    move-result v1

    const-string/jumbo v6, "smsip"

    const-string v7, "mmtel-video"

    if-eqz v1, :cond_15

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 585
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    const/16 v8, 0x12

    if-eq v1, v8, :cond_15

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 586
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v1

    if-ne v1, v4, :cond_15

    .line 587
    const-string v1, "getVoiceTechTypeOff"

    invoke-virtual {v0, v3, v7, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 589
    invoke-virtual {v0, v3, v12, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 591
    invoke-virtual {v0, v3, v6, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 593
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 596
    :cond_15
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v4, :cond_1a

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mAECModule:Lcom/sec/internal/ims/aec/AECModule;

    if-eqz v1, :cond_1a

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 597
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Lcom/sec/internal/ims/aec/AECModule;->isEntitlementRequired(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 598
    const/16 v1, 0x12

    if-eq v2, v1, :cond_17

    .line 599
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mAECModule:Lcom/sec/internal/ims/aec/AECModule;

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/aec/AECModule;->getVoLteEntitlementStatus(I)Z

    move-result v1

    if-nez v1, :cond_16

    .line 601
    const-string v1, "VoLTE ES not ready"

    invoke-virtual {v0, v3, v7, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 603
    invoke-virtual {v0, v3, v12, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 607
    :cond_16
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mAECModule:Lcom/sec/internal/ims/aec/AECModule;

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/aec/AECModule;->getSMSoIpEntitlementStatus(I)Z

    move-result v1

    if-nez v1, :cond_17

    .line 608
    const-string v1, "SMS ES not ready"

    invoke-virtual {v0, v3, v6, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 613
    :cond_17
    const/16 v1, 0x12

    if-ne v2, v1, :cond_19

    .line 614
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mAECModule:Lcom/sec/internal/ims/aec/AECModule;

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/aec/AECModule;->getVoWiFiEntitlementStatus(I)Z

    move-result v1

    if-nez v1, :cond_18

    .line 616
    const-string v1, "VoWiFi ES not ready"

    invoke-virtual {v0, v3, v7, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 618
    invoke-virtual {v0, v3, v12, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    .line 622
    :cond_18
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mAECModule:Lcom/sec/internal/ims/aec/AECModule;

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/aec/AECModule;->getSMSoIpEntitlementStatus(I)Z

    move-result v1

    if-nez v1, :cond_19

    .line 623
    const-string v1, "SMS ES not ready at IWLAN"

    invoke-virtual {v0, v3, v6, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    move-object v3, v1

    .line 628
    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "enabledServices: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1, v5}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 631
    :cond_1a
    invoke-static {v5}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 632
    const-string v1, "Temp SIM swapped."

    invoke-virtual {v0, v15, v7, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v15

    .line 636
    :cond_1b
    invoke-interface {v15}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    .line 637
    invoke-interface {v15, v3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 640
    :cond_1c
    if-nez v10, :cond_1d

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 641
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v1

    array-length v4, v1

    const/4 v6, 0x0

    :goto_d
    if-ge v6, v4, :cond_1d

    aget-object v7, v1, v6

    .line 642
    .local v7, "service":Ljava/lang/String;
    const-string v8, "RCS service off"

    invoke-virtual {v0, v15, v7, v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v15

    .line 641
    .end local v7    # "service":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto :goto_d

    .line 646
    :cond_1d
    return-object v15
.end method

.method public getLastPcscfIp()Ljava/lang/String;
    .locals 4

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfIpList:Ljava/util/List;

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 235
    const-string v0, "RegiGvnEur"

    const-string v2, "getPcscf: empty P-CSCF list."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    return-object v1

    .line 238
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    if-gez v0, :cond_1

    .line 239
    return-object v1

    .line 242
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    add-int/lit8 v0, v0, -0x1

    .line 243
    .local v0, "lastPcscfIpIdx":I
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    if-nez v2, :cond_2

    .line 244
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNumOfPcscfIp:I

    .line 246
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfIpList:Ljava/util/List;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfIpList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int v3, v0, v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 248
    .local v2, "lastPcscf":Ljava/lang/String;
    if-nez v2, :cond_3

    .line 249
    return-object v1

    .line 251
    :cond_3
    return-object v2
.end method

.method protected getWaitTime()I
    .locals 2

    .line 706
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegBaseTime:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    shl-int/2addr v0, v1

    .line 708
    .local v0, "waitTime":I
    if-lez v0, :cond_0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMaxTime:I

    if-le v0, v1, :cond_1

    .line 709
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMaxTime:I

    .line 711
    :cond_1
    return v0
.end method

.method public isDelayedDeregisterTimerRunning()Z
    .locals 4

    .line 911
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    const-string v1, "RegiGvnEur["

    const-string v2, "]"

    if-nez v0, :cond_1

    .line 912
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getCallStatus()I

    move-result v0

    if-eqz v0, :cond_1

    .line 913
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithVoPSNeeded()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithRATNeeded()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 914
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eqz v0, :cond_1

    .line 915
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "isDelayedDeregisterTimerRunning: Timer will start soon. return true."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 916
    const/4 v0, 0x1

    return v0

    .line 919
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isDelayedDeregisterTimerRunning ["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mDelayedDeregisterTimerRunning:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mDelayedDeregisterTimerRunning:Z

    return v0
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 4
    .param p1, "rat"    # I

    .line 969
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTeliaCo()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 970
    return v1

    .line 972
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x12

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 977
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 978
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 979
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 980
    return v1

    .line 982
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 985
    :cond_3
    return v2

    .line 974
    .end local v0    # "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    :cond_4
    :goto_0
    return v1
.end method

.method public isReadyToRegister(I)Z
    .locals 13
    .param p1, "rat"    # I

    .line 726
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 727
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 728
    return v1

    .line 731
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    .line 732
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 731
    const/4 v2, 0x0

    const-string/jumbo v3, "user_setup_complete"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 733
    .local v0, "isSetupWizardCompleted":Z
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v3

    const-string v4, "RegiGvnEur"

    if-eqz v3, :cond_2

    if-nez v0, :cond_2

    .line 734
    const-string v1, "SetupWizard is not completed"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    return v2

    .line 738
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const-string v6, "]"

    const-string v7, "RegiGvnEur["

    if-ne v3, v5, :cond_3

    .line 739
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    return v2

    .line 741
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v3, v3, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v3, :cond_4

    .line 742
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    return v2

    .line 746
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v5

    invoke-interface {v3, v5}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v3

    const/16 v5, 0xb

    const/16 v8, 0x12

    if-eqz v3, :cond_6

    .line 747
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->allowRoaming()Z

    move-result v3

    if-nez v3, :cond_6

    .line 748
    if-ne p1, v8, :cond_5

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 749
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v3

    if-ne v3, v5, :cond_5

    .line 750
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v9, "VoWIFI skip for roaming check"

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 752
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isReadyToRegister: roaming is not allowed."

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 754
    return v2

    .line 759
    :cond_6
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 760
    return v1

    .line 763
    :cond_7
    if-eq p1, v8, :cond_8

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 764
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getVoiceTechType(I)I

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 765
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v3

    if-ne v3, v5, :cond_8

    .line 766
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v9, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v9, :cond_8

    .line 767
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    invoke-interface {v3, v2, v2, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyVolteSettingChanged(ZZI)V

    .line 771
    :cond_8
    const/16 v3, 0xd

    const/4 v9, 0x3

    const/4 v10, 0x2

    if-eq p1, v3, :cond_b

    if-eq p1, v8, :cond_b

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 773
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v3

    if-ne v3, v5, :cond_b

    .line 774
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x6

    new-array v5, v5, [Lcom/sec/internal/ims/util/Mno;

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    aput-object v11, v5, v2

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    aput-object v11, v5, v1

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    aput-object v11, v5, v10

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->WINDTRE:Lcom/sec/internal/ims/util/Mno;

    aput-object v11, v5, v9

    const/4 v11, 0x4

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->VODAFONE:Lcom/sec/internal/ims/util/Mno;

    aput-object v12, v5, v11

    const/4 v11, 0x5

    sget-object v12, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v12, v5, v11

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v3

    if-nez v3, :cond_9

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 775
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 776
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isReadyToRegister: Not LTE area"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->DATA_RAT_IS_NOT_LTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 778
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegistrationRat(I)V

    .line 779
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    if-eqz v1, :cond_a

    .line 780
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sec/ims/ImsRegistration;->setCurrentRat(I)V

    .line 782
    :cond_a
    return v2

    .line 786
    :cond_b
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v3

    const-string v5, "ims"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 787
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    invoke-interface {v3, v11}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 788
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isEpdgHandoverInProgress()Z

    move-result v3

    if-nez v3, :cond_f

    .line 789
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isSrvccCase()Z

    move-result v3

    if-eqz v3, :cond_e

    .line 790
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    new-array v9, v9, [Lcom/sec/internal/ims/util/Mno;

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    aput-object v11, v9, v2

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->ORANGE_SWITZERLAND:Lcom/sec/internal/ims/util/Mno;

    aput-object v11, v9, v1

    sget-object v11, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v11, v9, v10

    invoke-virtual {v3, v9}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v3

    if-nez v3, :cond_d

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 791
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v3

    if-nez v3, :cond_d

    .line 792
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->blockDeregisterDuringSRVCC()Z

    move-result v3

    if-eqz v3, :cond_c

    goto :goto_2

    .line 796
    :cond_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v9, "isReadyToRegister: SRVCC case"

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 793
    :cond_d
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isReadyToRegister: Skip deregister SRVCC"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 794
    return v2

    .line 798
    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isReadyToRegister: call state is not idle"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    return v2

    .line 803
    :cond_f
    :goto_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    new-array v9, v10, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v10, v9, v2

    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v10, v9, v1

    invoke-virtual {v3, v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v3

    if-eqz v3, :cond_11

    if-ne p1, v8, :cond_11

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 804
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 809
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getWifiStatus(Landroid/content/Context;I)I

    move-result v3

    .line 810
    .local v3, "wifion":I
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v8

    .line 811
    .local v8, "vowifi_enable":Z
    if-eqz v3, :cond_10

    if-nez v8, :cond_11

    .line 812
    :cond_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "VoWiFi menu is not enabled or WIFI is not enabled"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 814
    return v2

    .line 819
    .end local v3    # "wifion":I
    .end local v8    # "vowifi_enable":Z
    :cond_11
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->blockDeregisterDuringSRVCC()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDelayedDeregisterTimerRunning()Z

    move-result v3

    if-eqz v3, :cond_14

    .line 820
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "isReadyToRegister: DelayedDeregisterTimer Running."

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 821
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithVoPSNeeded()Z

    move-result v3

    if-nez v3, :cond_13

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithRATNeeded()Z

    move-result v3

    if-nez v3, :cond_13

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 822
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-interface {v3, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v3

    iget-boolean v3, v3, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eqz v3, :cond_12

    goto :goto_4

    .line 826
    :cond_12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v8, "isReadyToRegister: LTE attached. Delete DelayedDeregisterTimer."

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->onDelayedDeregister()V

    goto :goto_5

    .line 823
    :cond_13
    :goto_4
    return v2

    .line 831
    :cond_14
    :goto_5
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v8, 0x31

    invoke-interface {v3, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v3

    if-eqz v3, :cond_15

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 832
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 833
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v8, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v3, v8, :cond_15

    .line 834
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isReadyToRegister: networkModeChangeTimer Running."

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_NW_MODE_CHANGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 836
    return v2

    .line 839
    :cond_15
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v8, 0x85

    invoke-interface {v3, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v3

    if-eqz v3, :cond_16

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 840
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 841
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "stopPdn would be called soon. Skip IMS registration"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    return v2

    .line 845
    :cond_16
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 846
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    const-string/jumbo v6, "rcs_pre_consent"

    invoke-static {v3, v5, v6, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v3

    .line 848
    .local v3, "rcsPreConsent":I
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v5

    if-eqz v5, :cond_19

    if-ne v3, v1, :cond_19

    .line 851
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    const/4 v6, -0x1

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 852
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    .line 851
    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v5

    if-ne v5, v1, :cond_17

    move v5, v1

    goto :goto_6

    :cond_17
    move v5, v2

    .line 853
    .local v5, "isRcsUserSettingEnabled":Z
    :goto_6
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    .line 854
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 853
    const-string/jumbo v8, "version"

    invoke-static {v6, v8, v7}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 855
    .local v6, "configVersion":I
    if-gtz v6, :cond_18

    if-nez v5, :cond_18

    .line 856
    const-string v1, "isReadyToRegister: User don\'t try RCS service yet"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    return v2

    .line 860
    :cond_18
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 861
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    .line 860
    const-string v9, "defaultmsgappinuse"

    invoke-static {v7, v9, v8}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    if-eq v7, v1, :cond_19

    .line 862
    const-string v1, "isReadyToRegister: Default MSG app isn\'t used for RCS"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    return v2

    .line 867
    .end local v5    # "isRcsUserSettingEnabled":Z
    .end local v6    # "configVersion":I
    :cond_19
    return v1
.end method

.method public isSrvccCase()Z
    .locals 2

    .line 1066
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1067
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->network:I

    invoke-static {v0}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkClass(I)I

    move-result v0

    sget v1, Lcom/sec/ims/extensions/TelephonyManagerExt;->NETWORK_CLASS_2_G:I

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1069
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

    .line 1066
    :goto_0
    return v0
.end method

.method public isThrottled()Z
    .locals 6

    .line 289
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 290
    return v1

    .line 293
    :cond_0
    iget-wide v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiAt:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    .line 294
    return v1

    .line 297
    :cond_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentPdnFailed:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 298
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v3, 0xb

    if-ne v0, v3, :cond_3

    .line 300
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x3

    new-array v3, v3, [Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    aput-object v4, v3, v2

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->SFR:Lcom/sec/internal/ims/util/Mno;

    aput-object v4, v3, v1

    const/4 v4, 0x2

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->VODAFONE:Lcom/sec/internal/ims/util/Mno;

    aput-object v5, v3, v4

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 301
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    const/16 v3, 0x12

    if-ne v0, v3, :cond_2

    .line 302
    return v2

    .line 305
    :cond_2
    return v1

    .line 308
    :cond_3
    return v2
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 1075
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    .line 1076
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_1

    .line 1077
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 1078
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNumOfPcscfIp:I

    if-lt v0, v2, :cond_0

    .line 1079
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 1081
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1082
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "call state changed"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_0

    .line 1084
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 1086
    :goto_0
    return-void
.end method

.method public onDelayedDeregister()V
    .locals 4

    .line 930
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDelayedDeregisterTimerRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 931
    return-void

    .line 934
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDelayedDeregister : delete DelayedDeregisterTimer. mState ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 935
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 934
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->setDelayedDeregisterTimerRunning(Z)V

    .line 939
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_1

    .line 942
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->addPendingUpdateRegistration(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    goto :goto_1

    .line 943
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_4

    .line 944
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithVoPSNeeded()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithRATNeeded()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 947
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_1

    .line 945
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_1

    .line 950
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 952
    :goto_1
    return-void
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 8
    .param p1, "reason"    # Ljava/lang/String;

    .line 351
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getConfigDualIMS()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DSDS_SI_DDS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "]"

    const-string v2, "RegiGvnEur["

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 352
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    if-eq v0, v3, :cond_0

    .line 353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPdnRequestFailed, SIM slot is not DDS slot"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    return-void

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v3, 0xb

    if-eq v0, v3, :cond_1

    .line 358
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPdnRequestFailed, not IMS PDN"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    return-void

    .line 362
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-interface {v0, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCurrentNetworkByPhoneId(I)I

    move-result v0

    const/16 v4, 0xd

    if-eq v0, v4, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 363
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    if-ne v0, v3, :cond_3

    .line 364
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->BOG:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v4, :cond_2

    .line 365
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "onPdnRequestFailed applied in non LTE"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 367
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPdnRequestFailed ignore in non LTE"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    return-void

    .line 372
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    if-ne v0, v3, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 373
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v3

    invoke-interface {v0, v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 374
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->allowRoaming()Z

    move-result v0

    if-nez v0, :cond_4

    .line 375
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onPdnRequestFailed ignore in Roaming Status"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    return-void

    .line 379
    :cond_4
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 380
    const/4 v0, 0x0

    .line 382
    .local v0, "isNeedToStop":Z
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getPdnFailureReasons()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getMatchedPdnFailReason([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 383
    .local v1, "matchfrompdnfail":Ljava/lang/String;
    const-wide/16 v2, -0x1

    .line 385
    .local v2, "retryTime":J
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_6

    .line 386
    const/4 v0, 0x1

    .line 387
    const-string v4, ":"

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_5

    .line 388
    nop

    .line 389
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    .line 388
    invoke-virtual {v1, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 391
    :cond_5
    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->setRetryTimeOnPdnFail(J)V

    .line 394
    :cond_6
    if-eqz v0, :cond_8

    .line 395
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v6

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v4, v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 396
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 397
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentPdnFailed:Z

    .line 398
    iput-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNonVoLTESimByPdnFail:Z

    .line 399
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v6

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->onPdnDisconnected(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    .line 400
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_7

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_8

    .line 401
    :cond_7
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->updateEutranValues()V

    .line 404
    :cond_8
    return-void
.end method

.method public onRegistrationDone()V
    .locals 5

    .line 990
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationDone: state "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiRetryLimit:I

    .line 992
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    .line 993
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiAt:J

    .line 994
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->stopRetryTimer()V

    .line 996
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->H3G_SE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 997
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v3, 0x12

    if-ne v0, v3, :cond_1

    .line 999
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1000
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCountryCode:Ljava/lang/String;

    goto :goto_0

    .line 1002
    :cond_0
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCountryCode:Ljava/lang/String;

    .line 1005
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistrationDone: mCountryCode"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1007
    :cond_1
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 11
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    .line 98
    .local v0, "phoneId":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistrationError: state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " retryAfter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mCurPcscfIpIdx "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mNumOfPcscfIp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNumOfPcscfIp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mFailureCounter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mIsPermanentStopped "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnEur"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 102
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationError : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", fail count : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 103
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 104
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 105
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 106
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiRetryLimit:I

    const/4 v4, 0x3

    if-le v1, v4, :cond_0

    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError: REGI_RETRY_LIMIT is "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiRetryLimit:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " so ship re-config."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 110
    :cond_0
    add-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiRetryLimit:I

    .line 111
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v1

    .line 112
    .local v1, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    if-eqz v1, :cond_1

    .line 113
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/config/ConfigModule;->startAcs(I)V

    .line 116
    .end local v1    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_1
    :goto_0
    return-void

    .line 121
    :cond_2
    if-gez p2, :cond_3

    .line 122
    const/4 p2, 0x0

    .line 125
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x0

    const-wide/16 v5, 0x3e8

    if-nez v1, :cond_1a

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 126
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v7, :cond_4

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    :cond_4
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    .line 127
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_3

    .line 139
    :cond_5
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    .line 140
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 142
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 143
    invoke-direct {p0, p2, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->forbiddenErrorHandling(II)I

    move-result p2

    .line 144
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    if-ne v1, v3, :cond_14

    .line 145
    return-void

    .line 147
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 148
    invoke-direct {p0, p2, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->timeoutHandling(II)I

    move-result p2

    goto/16 :goto_1

    .line 149
    :cond_7
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v7, :cond_c

    :cond_8
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 150
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v1

    const/16 v7, 0xb

    if-ne v1, v7, :cond_c

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->ERROR_4XX:Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;

    .line 151
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->equals(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-nez v1, :cond_9

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->ERROR_5XX:Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;

    .line 152
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->equals(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-nez v1, :cond_9

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->ERROR_6XX:Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;

    .line 153
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->equals(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 155
    :cond_9
    if-eqz p2, :cond_a

    .line 156
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 158
    :cond_a
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isLastPcscfAddr()Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v7, :cond_14

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->USE_PROXY:Lcom/sec/ims/util/SipError;

    .line 159
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_INTERNAL_ERROR:Lcom/sec/ims/util/SipError;

    .line 160
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    .line 161
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 162
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 163
    :cond_b
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v7, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 164
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->resetPcscfList()V

    .line 165
    const/4 p2, 0x1

    goto/16 :goto_1

    .line 167
    :cond_c
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 168
    const-string v1, "onRegistrationError: stack crashed."

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 169
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v3, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 170
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 171
    return-void

    .line 172
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v7, 0x2

    new-array v7, v7, [Lcom/sec/internal/ims/util/Mno;

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    aput-object v8, v7, v4

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->MEGAFON_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v8, v7, v3

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    if-eqz v1, :cond_f

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SERVICE_UNAVAILABLE:Lcom/sec/ims/util/SipError;

    .line 173
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 174
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isLastPcscfAddr()Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v7, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v7, :cond_e

    .line 175
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v7, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 176
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->resetPcscfList()V

    .line 178
    :cond_e
    const/4 p2, 0x1

    goto :goto_1

    .line 179
    :cond_f
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-virtual {p1}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v7, 0x1f7

    if-ne v1, v7, :cond_13

    .line 180
    const-string v1, "SERVICE_UNAVAILABLE : "

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 181
    if-nez p2, :cond_10

    .line 182
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getWaitTime()I

    move-result p2

    .line 184
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    int-to-long v9, p2

    mul-long/2addr v9, v5

    add-long/2addr v7, v9

    .line 185
    .local v7, "waitTime":J
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getLastPcscfIp()Ljava/lang/String;

    move-result-object v1

    .line 186
    .local v1, "lastPcscf":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_11

    .line 187
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfRetryTimeMap:Ljava/util/Map;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v9, v1, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    :cond_11
    iget-boolean v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->checkEndPcscfList:Z

    if-nez v9, :cond_12

    .line 190
    const/4 p2, 0x1

    .line 192
    .end local v1    # "lastPcscf":Ljava/lang/String;
    .end local v7    # "waitTime":J
    :cond_12
    goto :goto_1

    :cond_13
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SPAIN:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v7, :cond_12

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SERVICE_UNAVAILABLE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 193
    if-lez p2, :cond_14

    .line 194
    const-string v1, "onRegistrationError: Retry with retryAfter to same PCSCF address in case of 503"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 195
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 199
    :cond_14
    :goto_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isLastPcscfAddr()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 200
    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 201
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 202
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->checkEndPcscfList:Z

    .line 209
    :cond_15
    if-nez p2, :cond_16

    .line 210
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getActualWaitTime()I

    move-result p2

    .line 211
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "retryAfter set to ActualWaitTime = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "; mFailureCounter = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    :cond_16
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_19

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->checkEndPcscfList:Z

    if-eqz v1, :cond_19

    .line 216
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfRetryTimeMap:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 217
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfRetryTimeMap:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 218
    .local v1, "getRetryTime":J
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v7, 0x0

    cmp-long v3, v3, v7

    if-gtz v3, :cond_17

    .line 219
    const/4 p2, 0x1

    goto :goto_2

    .line 221
    :cond_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long v3, v1, v3

    div-long/2addr v3, v5

    long-to-int p2, v3

    goto :goto_2

    .line 224
    .end local v1    # "getRetryTime":J
    :cond_18
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getWaitTime()I

    move-result p2

    .line 227
    :cond_19
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    int-to-long v3, p2

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiAt:J

    .line 228
    int-to-long v1, p2

    mul-long/2addr v1, v5

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->startRetryTimer(J)V

    .line 229
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRetryAfter:I

    goto :goto_5

    .line 128
    :cond_1a
    :goto_3
    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    .line 129
    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 130
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 131
    const/16 p2, 0x80

    goto :goto_4

    .line 133
    :cond_1b
    const/4 p2, 0x1

    .line 135
    :goto_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    int-to-long v3, p2

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiAt:J

    .line 136
    int-to-long v1, p2

    mul-long/2addr v1, v5

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->startRetryTimer(J)V

    .line 137
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRetryAfter:I

    .line 231
    :goto_5
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 4
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 678
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSipError: service="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    invoke-static {p1}, Lcom/sec/ims/settings/ImsProfile;->isRcsService(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 681
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "403 Forbidden for RCS service"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 682
    const-string v0, "RegiGvnEur"

    const-string/jumbo v2, "onSipError() deregister RCS by 403 Forbidden"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    :cond_0
    const-string v0, "mmtel"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 686
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 687
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 688
    :cond_1
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeCurrentPcscfAndInitialRegister(Z)V

    .line 691
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_3

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 692
    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 693
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->removeCurrentPcscfAndInitialRegister(Z)V

    .line 697
    :cond_3
    return-object p2
.end method

.method public onSubscribeError(ILcom/sec/ims/util/SipError;)V
    .locals 7
    .param p1, "event"    # I
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onSubscribeError: state "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", error "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", event "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELENOR_DK:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_2

    if-nez p1, :cond_2

    .line 266
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v3, 0x193

    const/4 v4, 0x0

    if-ne v0, v3, :cond_1

    .line 267
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mSubscribeForbiddenCounter:I

    const/4 v3, 0x1

    add-int/2addr v0, v3

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mSubscribeForbiddenCounter:I

    .line 268
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v5, 0x2c

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 269
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v6, "Subscribe Error. Deregister.."

    invoke-interface {v0, v5, v3, v3, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 271
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mSubscribeForbiddenCounter:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onSubscribeError: state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "  mFailureCounter: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isLastPcscfAddr()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 275
    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurPcscfIpIdx:I

    .line 278
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getWaitTime()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRetryAfter:I

    .line 279
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRetryAfter:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiAt:J

    .line 280
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRetryAfter:I

    int-to-long v0, v0

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->startRetryTimer(J)V

    goto :goto_0

    .line 282
    :cond_1
    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mSubscribeForbiddenCounter:I

    .line 285
    :cond_2
    :goto_0
    return-void
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 7
    .param p1, "callState"    # I

    .line 463
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->setCallStatus(I)V

    .line 465
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x5

    new-array v4, v4, [Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->TELE2NL:Lcom/sec/internal/ims/util/Mno;

    aput-object v5, v4, v2

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    aput-object v5, v4, v3

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    aput-object v5, v4, v1

    const/4 v5, 0x3

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->MEGAFON_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v6, v4, v5

    const/4 v5, 0x4

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v6, v4, v5

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 466
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getCallStatus()I

    move-result v0

    if-nez v0, :cond_1

    .line 467
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mLastPcscfList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 468
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mLastPcscfList:Ljava/util/List;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->updatePcscfIpList(Ljava/util/List;)V

    .line 469
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mLastPcscfList:Ljava/util/List;

    .line 473
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->blockDeregisterDuringSRVCC()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 474
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getCallStatus()I

    move-result v0

    if-nez v0, :cond_3

    .line 475
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    new-array v1, v1, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v4, v1, v2

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithVoPSNeeded()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDeregisterWithRATNeeded()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 476
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->outOfService:Z

    if-eqz v0, :cond_3

    .line 477
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "onTelephonyCallStatusChanged: delayedDeregisterTimer 10 seconds start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->setDelayedDeregisterTimerRunning(Z)V

    .line 481
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v2, 0x80

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x2710

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 485
    :cond_3
    return-void
.end method

.method public onVolteSettingChanged()V
    .locals 6

    .line 872
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getVoiceTechType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 873
    .local v0, "isVolteOn":Z
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RegiGvnEur["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onVolteSettingChanged: isVolteOn="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 875
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x4

    new-array v4, v4, [Lcom/sec/internal/ims/util/Mno;

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;

    aput-object v5, v4, v2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    aput-object v2, v4, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    aput-object v2, v4, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    aput-object v2, v4, v1

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 876
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->updateEutranValues()V

    .line 878
    :cond_1
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 6
    .param p1, "releaseCase"    # I

    .line 316
    const-string v0, "]"

    const-string v1, "RegiGvnEur["

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v3, :cond_2

    .line 317
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->isDelayedDeregisterTimerRunning()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 318
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "releaseThrottle: delete DelayedDeregisterTimer on fligt mode"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->setDelayedDeregisterTimerRunning(Z)V

    goto :goto_0

    .line 320
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 321
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "onReceive: FLIGHT_MODE is changed"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v4, 0x17

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 323
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v5, "flight mode enabled"

    invoke-interface {v3, v4, v2, v2, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 325
    :cond_1
    :goto_0
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    goto :goto_1

    .line 326
    :cond_2
    const/4 v3, 0x4

    if-ne p1, v3, :cond_3

    .line 327
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    .line 328
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentPdnFailed:Z

    .line 329
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mCurImpu:I

    .line 330
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNonVoLTESimByPdnFail:Z

    goto :goto_1

    .line 331
    :cond_3
    const/4 v3, 0x6

    if-ne p1, v3, :cond_4

    .line 332
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    .line 333
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentPdnFailed:Z

    .line 334
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNonVoLTESimByPdnFail:Z

    .line 337
    :cond_4
    :goto_1
    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentStopped:Z

    if-eqz v3, :cond_5

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsPermanentPdnFailed:Z

    if-nez v3, :cond_6

    .line 338
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "releaseThrottle: case by "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    :cond_6
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_7

    .line 342
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mFailureCounter:I

    .line 343
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mRegiAt:J

    .line 344
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->stopRetryTimer()V

    .line 346
    :cond_7
    return-void
.end method

.method public resetPcscfList()V
    .locals 1

    .line 256
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mIsValid:Z

    .line 257
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->checkEndPcscfList:Z

    .line 258
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mPcscfRetryTimeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 259
    return-void
.end method

.method public updateEutranValues()V
    .locals 8

    .line 1021
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v1, "mmtel"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1023
    return-void

    .line 1026
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getVoiceTechType()I

    move-result v0

    .line 1027
    .local v0, "voiceTech":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegiGvnEur["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateEutranValues : voiceTech : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1028
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 1030
    .local v1, "eutranValue":Landroid/content/ContentValues;
    const/4 v2, 0x1

    const-string/jumbo v3, "voice_domain_pref_eutran"

    if-nez v0, :cond_1

    .line 1032
    const/4 v4, 0x3

    .line 1033
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1032
    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 1036
    :cond_1
    nop

    .line 1037
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1036
    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1039
    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x2

    new-array v5, v5, [Lcom/sec/internal/ims/util/Mno;

    const/4 v6, 0x0

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->TELIA_NORWAY:Lcom/sec/internal/ims/util/Mno;

    aput-object v7, v5, v6

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELIA_SWE:Lcom/sec/internal/ims/util/Mno;

    aput-object v6, v5, v2

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mNonVoLTESimByPdnFail:Z

    if-eqz v4, :cond_2

    .line 1040
    nop

    .line 1041
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1040
    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1044
    :cond_2
    const-string v2, "content://com.sec.ims.settings/global"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "simslot"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1045
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v2

    .line 1047
    .local v2, "uri":Landroid/net/Uri;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v1, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1048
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

    .line 448
    .local p1, "pcscfIpList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegiGvnEur["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "updatePcscfIpList: null P-CSCF list!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    return-void

    .line 452
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mMno:Lcom/sec/internal/ims/util/Mno;

    const/4 v1, 0x5

    new-array v1, v1, [Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x0

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELE2NL:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->H3G:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->MEGAFON_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v2

    const/4 v2, 0x4

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TELEKOM_ALBANIA:Lcom/sec/internal/ims/util/Mno;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 453
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->getCallStatus()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 454
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_2

    .line 455
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorEur;->mLastPcscfList:Ljava/util/List;

    goto :goto_0

    .line 457
    :cond_2
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->updatePcscfIpList(Ljava/util/List;)V

    .line 459
    :goto_0
    return-void
.end method
