.class public Lcom/sec/internal/ims/imsservice/RegisterTask;
.super Ljava/lang/Object;
.source "RegisterTask.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/RegisterTask$NotAvailableReason;,
        Lcom/sec/internal/ims/imsservice/RegisterTask$RecoveryReason;,
        Lcom/sec/internal/ims/imsservice/RegisterTask$DetailedDeregiReason;,
        Lcom/sec/internal/ims/imsservice/RegisterTask$DeregiReason;,
        Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegisterTask"

.field public static final REASON_AIRPLANE_MODE_ON:Ljava/lang/String; = "AirplaneModeOn"

.field public static final REASON_IMS_NOT_AVAILABLE:Ljava/lang/String; = "ImsNotAvailable"

.field public static final REASON_IMS_PDN_REQUEST:Ljava/lang/String; = "ImsPdnRequst"

.field public static final REASON_MANUAL_DEREGI:Ljava/lang/String; = "ManualDeregi"

.field public static final REASON_PLMN_CHANGED:Ljava/lang/String; = "PlmnChanged"

.field public static final REASON_REGISTERED:Ljava/lang/String; = "Registered"

.field public static final REASON_REGISTRATION_ERROR:Ljava/lang/String; = "RegistrationError"

.field public static final REASON_SIM_REFRESH:Ljava/lang/String; = "SimRefresh"

.field public static final REASON_TIMS_EXPIRED:Ljava/lang/String; = "TimsExpired"

.field public static final REASON_TIMS_REFRESHING:Ljava/lang/String; = "TimsRefreshing"

.field public static final REASON_VOPS_CHANGED:Ljava/lang/String; = "VopsChanged"


# instance fields
.field mContext:Landroid/content/Context;

.field mDeregiReason:I

.field private mDnsQueryRetryCount:I

.field private mFilteredReason:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

.field mHasForcedPendingUpdate:Z

.field public mHasPendingDeregister:Z

.field public mHasPendingEpdgHandover:Z

.field public mHasPendingRegister:Z

.field mHasPendingUpdate:Z

.field mImmediatePendingUpdate:Z

.field public mIsRefreshReg:Z

.field public mIsUpdateRegistering:Z

.field private mKeepEmergencyTask:Z

.field public mKeepPdn:Z

.field private mLastRegiFailReason:I

.field mMno:Lcom/sec/internal/ims/util/Mno;

.field protected mNetworkConnected:Landroid/net/Network;

.field mNotAvailableReason:I

.field mObject:Ljava/lang/Object;

.field private mPcscfHostname:Ljava/lang/String;

.field mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

.field private mPdnType:I

.field mPhoneId:I

.field protected mProfile:Lcom/sec/ims/settings/ImsProfile;

.field mRcsProfile:Z

.field mRcsRegistrationBuilder:Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

.field mReason:Ljava/lang/String;

.field mRecoveryReason:Ljava/lang/String;

.field mReg:Lcom/sec/ims/ImsRegistration;

.field private mRegiFailReason:I

.field private mRegiRequestType:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

.field private mRegistrationRat:I

.field mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

.field mResult:Landroid/os/Message;

.field protected mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field mSuspendByIrat:Z

.field mSuspendBySnapshot:Z

.field mSuspended:Z

.field private misEpdgHandoverInProgress:Z


# direct methods
.method public constructor <init>(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;I)V
    .locals 7
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "regman"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p3, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;
    .param p6, "phoneId"    # I

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegistrationRat:I

    .line 34
    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    .line 35
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 36
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 37
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mResult:Landroid/os/Message;

    .line 38
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingUpdate:Z

    .line 39
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasForcedPendingUpdate:Z

    .line 40
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mImmediatePendingUpdate:Z

    .line 41
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    .line 42
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    .line 43
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    .line 44
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRcsProfile:Z

    .line 46
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    .line 47
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingRegister:Z

    .line 48
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingDeregister:Z

    .line 49
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsRefreshReg:Z

    .line 50
    const-string v2, ""

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReason:Ljava/lang/String;

    .line 51
    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRecoveryReason:Ljava/lang/String;

    .line 52
    const/16 v2, 0x29

    iput v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    .line 53
    iput v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNotAvailableReason:I

    .line 54
    const/4 v2, -0x1

    iput v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    .line 58
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReg:Lcom/sec/ims/ImsRegistration;

    .line 59
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 60
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mContext:Landroid/content/Context;

    .line 61
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 62
    iput v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDnsQueryRetryCount:I

    .line 63
    invoke-static {}, Lcom/sec/internal/ims/imsservice/RcsRegistration;->getBuilder()Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRcsRegistrationBuilder:Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    .line 66
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNetworkConnected:Landroid/net/Network;

    .line 68
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->misEpdgHandoverInProgress:Z

    .line 69
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingEpdgHandover:Z

    .line 77
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mFilteredReason:Ljava/util/List;

    .line 83
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepEmergencyTask:Z

    .line 188
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    .line 189
    iput-object p5, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mContext:Landroid/content/Context;

    .line 190
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    .line 191
    iput-object p4, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 192
    iput p6, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    .line 193
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepEmergencyTask:Z

    .line 195
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 196
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->MDMN:Lcom/sec/internal/ims/util/Mno;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 201
    :goto_0
    const-string v0, "mmtel-video"

    invoke-virtual {p1, v0}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 202
    const-string v0, "mmtel"

    invoke-virtual {p1, v0}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 203
    const-string/jumbo v0, "smsip"

    invoke-virtual {p1, v0}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 204
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRcsProfile:Z

    .line 207
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mContext:Landroid/content/Context;

    move-object v3, p3

    move-object v4, p0

    invoke-static/range {v1 .. v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getInstance(Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    .line 210
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegiFailReason:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mLastRegiFailReason:I

    .line 211
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->INITIAL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegiRequestType:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 212
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mFilteredReason:Ljava/util/List;

    .line 213
    return-void
.end method


# virtual methods
.method public addFilteredReason(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "reason"    # Ljava/lang/String;

    .line 743
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mFilteredReason:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 744
    return-void
.end method

.method public clearFilteredReason()V
    .locals 1

    .line 751
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mFilteredReason:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 752
    return-void
.end method

.method public clearNotAvailableReason()V
    .locals 1

    .line 507
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNotAvailableReason:I

    .line 508
    return-void
.end method

.method public clearUpdateRegisteringFlag()V
    .locals 1

    .line 511
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    .line 512
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingRegister:Z

    .line 513
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingDeregister:Z

    .line 514
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->misEpdgHandoverInProgress:Z

    .line 515
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mImmediatePendingUpdate:Z

    .line 516
    return-void
.end method

.method public clearUserAgent()V
    .locals 1

    .line 569
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 570
    return-void
.end method

.method public getDeregiCause(Lcom/sec/ims/util/SipError;)I
    .locals 3
    .param p1, "error"    # Lcom/sec/ims/util/SipError;

    .line 666
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "transportErrorCode: reason : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegisterTask"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 668
    invoke-virtual {p1}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    .line 670
    .local v0, "errorCode":I
    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_0

    const/16 v2, 0x14

    if-gt v1, v2, :cond_0

    .line 672
    const/4 v0, 0x1

    goto :goto_0

    .line 673
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    const/16 v2, 0x28

    if-gt v1, v2, :cond_1

    .line 675
    const/4 v0, 0x2

    goto :goto_0

    .line 676
    :cond_1
    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    const/16 v2, 0x29

    if-lt v1, v2, :cond_2

    const/16 v2, 0x46

    if-gt v1, v2, :cond_2

    .line 678
    const/16 v0, 0x10

    goto :goto_0

    .line 679
    :cond_2
    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    const/16 v2, 0x47

    if-lt v1, v2, :cond_3

    const/16 v2, 0x50

    if-gt v1, v2, :cond_3

    .line 681
    const/16 v0, 0x20

    .line 684
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_4

    .line 685
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getWFCSubscribeForbiddenCounter()I

    move-result v1

    if-lez v1, :cond_5

    .line 686
    const/16 v1, 0x969

    return v1

    .line 688
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_5

    .line 695
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 696
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 697
    const/16 v1, 0x57b

    .line 698
    .local v1, "voWiFiNotAllowedRegion":I
    const/16 v2, 0x57b

    return v2

    .line 703
    .end local v1    # "voWiFiNotAllowedRegion":I
    :cond_5
    return v0
.end method

.method public getDeregiReason()I
    .locals 1

    .line 495
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    return v0
.end method

.method public getDnsQueryRetryCount()I
    .locals 1

    .line 598
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDnsQueryRetryCount:I

    return v0
.end method

.method public getFilteredReason()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 747
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mFilteredReason:Ljava/util/List;

    return-object v0
.end method

.method public getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
    .locals 1

    .line 551
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    return-object v0
.end method

.method public getImsRegistration()Lcom/sec/ims/ImsRegistration;
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReg:Lcom/sec/ims/ImsRegistration;

    return-object v0
.end method

.method public getLastRegiFailReason()I
    .locals 1

    .line 719
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mLastRegiFailReason:I

    return v0
.end method

.method public getMno()Lcom/sec/internal/ims/util/Mno;
    .locals 1

    .line 559
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    return-object v0
.end method

.method public getNotAvailableReason()I
    .locals 1

    .line 503
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNotAvailableReason:I

    return v0
.end method

.method public getPcscfHostname()Ljava/lang/String;
    .locals 1

    .line 523
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPcscfHostname:Ljava/lang/String;

    return-object v0
.end method

.method public getPdnType()I
    .locals 1

    .line 471
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    return v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 535
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    return v0
.end method

.method public getProfile()Lcom/sec/ims/settings/ImsProfile;
    .locals 1

    .line 447
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    return-object v0
.end method

.method public getRcsRegistrationBuilder()Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;
    .locals 1

    .line 755
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRcsRegistrationBuilder:Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    return-object v0
.end method

.method public getReason()Ljava/lang/String;
    .locals 1

    .line 455
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReason:Ljava/lang/String;

    return-object v0
.end method

.method public getRegiFailReason()I
    .locals 1

    .line 727
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegiFailReason:I

    return v0
.end method

.method public getRegiRequestType()Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;
    .locals 1

    .line 735
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegiRequestType:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    return-object v0
.end method

.method public getRegistrationRat()I
    .locals 1

    .line 475
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegistrationRat:I

    return v0
.end method

.method public getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    return-object v0
.end method

.method public getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 1

    .line 555
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    return-object v0
.end method

.method public hasCall()Z
    .locals 12

    .line 573
    const/4 v0, 0x0

    .line 574
    .local v0, "sessionCount":I
    const/4 v1, 0x0

    .line 575
    .local v1, "hasEmergencyCall":Z
    const/4 v2, 0x0

    .line 577
    .local v2, "hasActiveCall":Z
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_0
    const-string v5, "com.sec.internal.ims.volte2.VolteServiceModule"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 578
    .local v5, "volteServiceClass":Ljava/lang/Class;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    const-string v7, "VolteServiceModule"

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v6

    .line 579
    .local v6, "vmObj":Ljava/lang/Object;
    const-string v7, "getSessionCount"

    new-array v8, v3, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v4

    invoke-virtual {v5, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 580
    .local v7, "getSessionCountMethod":Ljava/lang/reflect/Method;
    const-string v8, "hasEmergencyCall"

    new-array v9, v3, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v4

    invoke-virtual {v5, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 581
    .local v8, "hasEmergencyCallMethod":Ljava/lang/reflect/Method;
    const-string v9, "hasActiveCall"

    new-array v10, v3, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v4

    invoke-virtual {v5, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 583
    .local v9, "hasActiveCallMethod":Ljava/lang/reflect/Method;
    new-array v10, v3, [Ljava/lang/Object;

    iget v11, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v4

    invoke-static {v7, v6, v10}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move v0, v10

    .line 584
    new-array v10, v3, [Ljava/lang/Object;

    iget v11, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v4

    invoke-static {v8, v6, v10}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    move v1, v10

    .line 585
    new-array v10, v3, [Ljava/lang/Object;

    iget v11, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v4

    invoke-static {v9, v6, v10}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v10

    .line 588
    .end local v5    # "volteServiceClass":Ljava/lang/Class;
    .end local v6    # "vmObj":Ljava/lang/Object;
    .end local v7    # "getSessionCountMethod":Ljava/lang/reflect/Method;
    .end local v8    # "hasEmergencyCallMethod":Ljava/lang/reflect/Method;
    .end local v9    # "hasActiveCallMethod":Ljava/lang/reflect/Method;
    goto :goto_0

    .line 586
    :catch_0
    move-exception v5

    .line 587
    .local v5, "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v5}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 590
    .end local v5    # "e":Ljava/lang/ReflectiveOperationException;
    :goto_0
    if-lez v0, :cond_0

    if-nez v1, :cond_0

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    move v3, v4

    :goto_1
    return v3
.end method

.method public hasForcedPendingUpdate()Z
    .locals 1

    .line 527
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasForcedPendingUpdate:Z

    return v0
.end method

.method public hasPendingUpdate()Z
    .locals 1

    .line 531
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingUpdate:Z

    return v0
.end method

.method public isEpdgHandoverInProgress()Z
    .locals 1

    .line 711
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->misEpdgHandoverInProgress:Z

    return v0
.end method

.method public isNeedOmadmConfig()Z
    .locals 1

    .line 439
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getNeedOmadmConfig()Z

    move-result v0

    return v0
.end method

.method public varargs isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z
    .locals 5
    .param p1, "states"    # [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    .line 602
    const/4 v0, 0x0

    .line 604
    .local v0, "isMatched":Z
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 605
    .local v3, "state":Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v4, v3, :cond_0

    .line 606
    const/4 v0, 0x1

    .line 607
    goto :goto_1

    .line 604
    .end local v3    # "state":Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 611
    :cond_1
    :goto_1
    return v0
.end method

.method public isRcsOnly()Z
    .locals 1

    .line 715
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRcsProfile:Z

    return v0
.end method

.method public isRegistering()Z
    .locals 2

    .line 543
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 544
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v0, :cond_0

    .line 545
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->isRegistering()Z

    move-result v1

    return v1

    .line 547
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public isSuspended()Z
    .locals 2

    .line 433
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isSuspended: mSuspended("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") mSuspendByIrat("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegisterTask"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    if-eqz v0, :cond_0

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

.method public keepEmergencyTask(Z)V
    .locals 0
    .param p1, "keep"    # Z

    .line 615
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepEmergencyTask:Z

    .line 616
    return-void
.end method

.method public needKeepEmergencyTask()Z
    .locals 1

    .line 619
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepEmergencyTask:Z

    return v0
.end method

.method public onConnected(ILandroid/net/Network;)V
    .locals 3
    .param p1, "pdnType"    # I
    .param p2, "network"    # Landroid/net/Network;

    .line 217
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    const-string v1, "RegisterTask"

    if-eq p1, v0, :cond_0

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegisterTask: ignore connectivity event for network "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mPdnType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    return-void

    .line 222
    :cond_0
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNetworkConnected:Landroid/net/Network;

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegisterTask: PDN connected for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNetworkConnected:Landroid/net/Network;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->onPdnConnected(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    .line 226
    return-void
.end method

.method public onDisconnected(IZ)V
    .locals 4
    .param p1, "pdnType"    # I
    .param p2, "isPdnUp"    # Z

    .line 230
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    const-string v1, "RegisterTask"

    if-eq p1, v0, :cond_0

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegisterTask: ignore connectivity event for network "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mPdnType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    return-void

    .line 235
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNetworkConnected:Landroid/net/Network;

    .line 236
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RegisterTask: PDN disconnected for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, p0, p1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->onPdnDisconnected(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    .line 240
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mResult:Landroid/os/Message;

    if-eqz v1, :cond_1

    .line 241
    const/4 v2, -0x1

    iput v2, v1, Landroid/os/Message;->arg1:I

    .line 242
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 243
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mResult:Landroid/os/Message;

    .line 245
    :cond_1
    return-void
.end method

.method public onLocalIpChanged(IZ)V
    .locals 3
    .param p1, "networkType"    # I
    .param p2, "isStackedIpChanged"    # Z

    .line 375
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    const-string v1, "RegisterTask"

    if-eq p1, v0, :cond_0

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLocalIpChanged ignore connectivity event for network "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mPdnType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    return-void

    .line 381
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegisterTask: PDN changed for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, p2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyLocalIpChanged(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 384
    return-void
.end method

.method public onPcscfAddressChanged(ILjava/util/List;)V
    .locals 3
    .param p1, "networkType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 355
    .local p2, "pcscf":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    const-string v1, "RegisterTask"

    if-eq p1, v0, :cond_0

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPcscfAddressChanged ignore connectivity event for network "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mPdnType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    return-void

    .line 360
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPcscfPreference()I

    move-result v0

    if-eqz v0, :cond_1

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPcscfAddressChanged ignore profile not using PCO "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    .line 362
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getPcscfPreference()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 361
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    return-void

    .line 365
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPcscfAddressChanged: PDN changed for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v0, p0, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 368
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 369
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mGovernor:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->updatePcscfIpList(Ljava/util/List;)V

    .line 371
    :cond_2
    return-void
.end method

.method public onResumed(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 275
    const-string v0, "RegisterTask"

    const-string v1, "onResumed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    if-nez v1, :cond_0

    .line 277
    const-string v1, "already resumed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    return-void

    .line 281
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingRegister:Z

    if-eqz v1, :cond_1

    .line 284
    const-string/jumbo v1, "trigger pended IMS registration"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingRegister:Z

    .line 287
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasForcedPendingUpdate:Z

    .line 288
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->doPendingUpdateRegistration()V

    .line 291
    :cond_1
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    .line 293
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    if-nez v1, :cond_6

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    if-eqz v1, :cond_2

    goto :goto_2

    .line 297
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 299
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_3

    goto :goto_0

    .line 302
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_5

    .line 303
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->updateCapabilities(I)V

    goto :goto_1

    .line 301
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 305
    :cond_5
    :goto_1
    return-void

    .line 294
    :cond_6
    :goto_2
    const-string v1, "Suspended by IRAT, skip resume and tryRegister"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    return-void
.end method

.method public onResumedBySnapshot(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 328
    const-string v0, "RegisterTask"

    const-string v1, "onResumedBySnapshot"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    if-nez v1, :cond_0

    .line 330
    const-string v1, "already resumed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    return-void

    .line 334
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    .line 337
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    if-nez v2, :cond_5

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    if-eqz v2, :cond_1

    goto :goto_2

    .line 343
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 345
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 348
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_4

    .line 349
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->updateCapabilities(I)V

    goto :goto_1

    .line 347
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 351
    :cond_4
    :goto_1
    return-void

    .line 338
    :cond_5
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "skip resume : mSuspended "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mSuspendByIrat "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    return-void
.end method

.method public onSuspended(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 249
    const-string v0, "RegisterTask"

    const-string/jumbo v1, "onSuspended"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    if-eqz v1, :cond_0

    .line 251
    const-string v1, "already suspended"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    return-void

    .line 258
    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 259
    const-string v1, "has pended SIP REGISTER"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mHasPendingRegister:Z

    .line 263
    :cond_1
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    .line 265
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    if-eqz v1, :cond_2

    goto :goto_0

    .line 270
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 271
    return-void

    .line 266
    :cond_3
    :goto_0
    const-string v1, "Suspended by IRAT, skip suspend"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    return-void
.end method

.method public onSuspendedBySnapshot(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 309
    const-string v0, "RegisterTask"

    const-string/jumbo v1, "onSuspendedBySnapshot"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    if-eqz v1, :cond_0

    .line 311
    const-string v1, "already suspended"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    return-void

    .line 315
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    .line 317
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    if-eqz v2, :cond_1

    goto :goto_0

    .line 323
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 324
    return-void

    .line 318
    :cond_2
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "skip suspend : mSuspended "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mSuspendByIrat "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    return-void
.end method

.method public resumeByIrat()V
    .locals 3

    .line 411
    const-string v0, "RegisterTask"

    const-string v1, "Resumed by IRAT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    if-nez v1, :cond_0

    .line 413
    const-string v1, "already resumed"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    return-void

    .line 417
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    .line 419
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    if-nez v2, :cond_4

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    if-eqz v2, :cond_1

    goto :goto_0

    .line 424
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 426
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_3

    .line 428
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 430
    :cond_3
    return-void

    .line 420
    :cond_4
    :goto_0
    const-string v1, "Suspended by network, don\'t resume and tryRegister"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    return-void
.end method

.method public setDeregiCause(I)V
    .locals 1
    .param p1, "cause"    # I

    .line 623
    const/4 v0, 0x1

    if-eq p1, v0, :cond_9

    const/16 v0, 0x2a

    if-eq p1, v0, :cond_8

    const/16 v0, 0x7c

    if-eq p1, v0, :cond_7

    const/16 v0, 0x8f

    if-eq p1, v0, :cond_6

    const/16 v0, 0x322

    if-eq p1, v0, :cond_5

    const/16 v0, 0x327

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_9

    const/4 v0, 0x4

    if-eq p1, v0, :cond_9

    const/4 v0, 0x5

    if-eq p1, v0, :cond_3

    const/4 v0, 0x6

    if-eq p1, v0, :cond_2

    const/16 v0, 0xc

    if-eq p1, v0, :cond_1

    const/16 v0, 0xd

    if-eq p1, v0, :cond_0

    .line 657
    const/16 v0, 0x15

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    goto :goto_0

    .line 639
    :cond_0
    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 640
    goto :goto_0

    .line 636
    :cond_1
    const/16 v0, 0x17

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 637
    goto :goto_0

    .line 633
    :cond_2
    const/16 v0, 0x34

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 634
    goto :goto_0

    .line 630
    :cond_3
    const/16 v0, 0x1f

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 631
    goto :goto_0

    .line 654
    :cond_4
    const/16 v0, 0x33

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 655
    goto :goto_0

    .line 651
    :cond_5
    const/16 v0, 0x32

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 652
    goto :goto_0

    .line 648
    :cond_6
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 649
    goto :goto_0

    .line 645
    :cond_7
    const/16 v0, 0x1b

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 646
    goto :goto_0

    .line 642
    :cond_8
    const/16 v0, 0x19

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 643
    goto :goto_0

    .line 627
    :cond_9
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 628
    nop

    .line 660
    :goto_0
    return-void
.end method

.method public setDeregiReason(I)V
    .locals 0
    .param p1, "reason"    # I

    .line 491
    iput p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    .line 492
    return-void
.end method

.method public setDnsQueryRetryCount(I)V
    .locals 0
    .param p1, "retrycount"    # I

    .line 594
    iput p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDnsQueryRetryCount:I

    .line 595
    return-void
.end method

.method public setEpdgHandoverInProgress(Z)V
    .locals 0
    .param p1, "status"    # Z

    .line 707
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->misEpdgHandoverInProgress:Z

    .line 708
    return-void
.end method

.method public setImsRegistration(Lcom/sec/ims/ImsRegistration;)V
    .locals 0
    .param p1, "reg"    # Lcom/sec/ims/ImsRegistration;

    .line 483
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReg:Lcom/sec/ims/ImsRegistration;

    .line 484
    return-void
.end method

.method public setLastRegiFailReason(I)V
    .locals 0
    .param p1, "lastRegiFailReason"    # I

    .line 723
    iput p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mLastRegiFailReason:I

    .line 724
    return-void
.end method

.method public setNotAvailableReason(I)V
    .locals 0
    .param p1, "reason"    # I

    .line 499
    iput p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mNotAvailableReason:I

    .line 500
    return-void
.end method

.method public setPcscfHostname(Ljava/lang/String;)V
    .locals 0
    .param p1, "hostname"    # Ljava/lang/String;

    .line 519
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPcscfHostname:Ljava/lang/String;

    .line 520
    return-void
.end method

.method public setPdnType(I)V
    .locals 0
    .param p1, "pdn"    # I

    .line 467
    iput p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    .line 468
    return-void
.end method

.method public setProfile(Lcom/sec/ims/settings/ImsProfile;)V
    .locals 0
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 443
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    .line 444
    return-void
.end method

.method public setReason(Ljava/lang/String;)V
    .locals 0
    .param p1, "reason"    # Ljava/lang/String;

    .line 451
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReason:Ljava/lang/String;

    .line 452
    return-void
.end method

.method public setRegiFailReason(I)V
    .locals 0
    .param p1, "regiFailReason"    # I

    .line 731
    iput p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegiFailReason:I

    .line 732
    return-void
.end method

.method public setRegiRequestType(Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;)V
    .locals 0
    .param p1, "regiRequestType"    # Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 739
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegiRequestType:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 740
    return-void
.end method

.method public setRegistrationRat(I)V
    .locals 0
    .param p1, "rat"    # I

    .line 479
    iput p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegistrationRat:I

    .line 480
    return-void
.end method

.method public setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V
    .locals 0
    .param p1, "state"    # Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    .line 463
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    .line 464
    return-void
.end method

.method public setUpdateRegistering(Z)V
    .locals 0
    .param p1, "updateRegistering"    # Z

    .line 539
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    .line 540
    return-void
.end method

.method public setUserAgent(Lcom/sec/internal/ims/imsservice/UserAgent;)V
    .locals 0
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 563
    if-eqz p1, :cond_0

    .line 564
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    .line 566
    :cond_0
    return-void
.end method

.method public suspendByIrat()V
    .locals 3

    .line 395
    const-string v0, "RegisterTask"

    const-string v1, "Suspended by IRAT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    if-eqz v1, :cond_0

    .line 397
    const-string v1, "already suspended"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    return-void

    .line 400
    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendByIrat:Z

    .line 402
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspended:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mSuspendBySnapshot:Z

    if-eqz v2, :cond_1

    goto :goto_0

    .line 407
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegman:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0, p0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->suspended(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 408
    return-void

    .line 403
    :cond_2
    :goto_0
    const-string v1, "Suspended by network, skip suspend"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 404
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegisterTask["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "][mProfile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mProfile:Lcom/sec/ims/settings/ImsProfile;

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mRegistrationRat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mRegistrationRat:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPdnType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPdnType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mState:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mObject="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mObject:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mReason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mPcscfHostname="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mPcscfHostname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDeregiReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mDeregiReason:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
