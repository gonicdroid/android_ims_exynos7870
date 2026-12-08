.class public Lcom/google/ims/ImsCallSessionImpl;
.super Lcom/android/ims/internal/IImsCallSession$Stub;
.source "ImsCallSessionImpl.java"


# static fields
.field private static final EVENT_CALL_ENDED_RETRY:I = 0x66

.field private static final EVENT_CALL_RETRY:I = 0x64

.field private static final EVENT_RETRY_AFTER_TIMEOUT:I = 0x65

.field private static final SET_LOCAL_CALL_PROFILE:I = 0x1

.field private static final SET_LOCAL_REMOTE_CALL_PROFILE:I = 0x3

.field private static final SET_REMOTE_CALL_PROFILE:I = 0x2

.field private static mEventCallRetryCounter:I

.field private static mEventCallRetryTotalTimer:I


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mCallId:Ljava/lang/String;

.field private mCallIdInt:I

.field private mCallProfile:Landroid/telephony/ims/ImsCallProfile;

.field private final mGoogleImsService:Lcom/google/ims/GoogleImsService;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private final mImpl:Lcom/android/ims/internal/IImsCallSession;

.field private final mImsVideoCallProvider:Lcom/google/ims/ImsVideoCallProviderImpl;

.field private mIsCWNotified:Z

.field private mIsConferenceHost:Z

.field private mIsConferenceParticipant:Z

.field private mIsEcbmSupport:Z

.field private mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

.field private mLocalCallProfile:Landroid/telephony/ims/ImsCallProfile;

.field private mRemoteCallProfile:Landroid/telephony/ims/ImsCallProfile;

.field private final mRttEventListener:Lcom/sec/ims/IRttEventListener;

.field private mSession:Lcom/sec/ims/volte2/IImsCallSession;

.field private mState:I

.field private final mVolteEventListener:Lcom/sec/ims/volte2/IImsCallSessionEventListener;

.field private final mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 83
    const/4 v0, 0x0

    sput v0, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryCounter:I

    .line 84
    sput v0, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryTotalTimer:I

    return-void
.end method

.method public constructor <init>(Landroid/telephony/ims/ImsCallProfile;Lcom/sec/ims/volte2/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;Lcom/google/ims/GoogleImsService;)V
    .locals 3
    .param p1, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .param p2, "callSession"    # Lcom/sec/ims/volte2/IImsCallSession;
    .param p3, "listener"    # Landroid/telephony/ims/aidl/IImsCallSessionListener;
    .param p4, "googleImsService"    # Lcom/google/ims/GoogleImsService;

    .line 91
    invoke-direct {p0}, Lcom/android/ims/internal/IImsCallSession$Stub;-><init>()V

    .line 55
    const-string v0, "ImsCallSessionImpl"

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->LOG_TAG:Ljava/lang/String;

    .line 66
    new-instance v0, Landroid/telephony/ims/ImsCallProfile;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroid/telephony/ims/ImsCallProfile;-><init>(II)V

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mLocalCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 68
    new-instance v0, Landroid/telephony/ims/ImsCallProfile;

    invoke-direct {v0, v1, v2}, Landroid/telephony/ims/ImsCallProfile;-><init>(II)V

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mRemoteCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 71
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsConferenceHost:Z

    .line 72
    iput-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsConferenceParticipant:Z

    .line 73
    iput-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsEcbmSupport:Z

    .line 74
    iput-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsCWNotified:Z

    .line 80
    const-string v1, ""

    iput-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallId:Ljava/lang/String;

    .line 81
    const/4 v1, -0x1

    iput v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallIdInt:I

    .line 82
    iput v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mState:I

    .line 85
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mHandlerThread:Landroid/os/HandlerThread;

    .line 86
    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mHandler:Landroid/os/Handler;

    .line 775
    new-instance v0, Lcom/google/ims/ImsCallSessionImpl$1;

    invoke-direct {v0, p0}, Lcom/google/ims/ImsCallSessionImpl$1;-><init>(Lcom/google/ims/ImsCallSessionImpl;)V

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mRttEventListener:Lcom/sec/ims/IRttEventListener;

    .line 813
    new-instance v0, Lcom/google/ims/ImsCallSessionImpl$2;

    invoke-direct {v0, p0}, Lcom/google/ims/ImsCallSessionImpl$2;-><init>(Lcom/google/ims/ImsCallSessionImpl;)V

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteEventListener:Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    .line 92
    iput-object p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 93
    invoke-direct {p0, v2}, Lcom/google/ims/ImsCallSessionImpl;->setCallProfile(I)V

    .line 94
    iput-object p2, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    .line 95
    iput-object p3, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    .line 97
    iput-object p0, p0, Lcom/google/ims/ImsCallSessionImpl;->mImpl:Lcom/android/ims/internal/IImsCallSession;

    .line 98
    iput-object p4, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const-class v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteEventListener:Lcom/sec/ims/volte2/IImsCallSessionEventListener;

    invoke-interface {v0, v1}, Lcom/sec/ims/volte2/IImsCallSession;->registerSessionEventListener(Lcom/sec/ims/volte2/IImsCallSessionEventListener;)V

    .line 103
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v1

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mRttEventListener:Lcom/sec/ims/IRttEventListener;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->registerRttEventListener(ILcom/sec/ims/IRttEventListener;)V

    .line 104
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v0

    iput v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallIdInt:I

    .line 106
    iget v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallIdInt:I

    if-lez v0, :cond_0

    .line 107
    iget v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallIdInt:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallId:Ljava/lang/String;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    :cond_0
    goto :goto_0

    .line 109
    :catch_0
    move-exception v0

    .line 110
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 112
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    new-instance v0, Lcom/google/ims/ImsVideoCallProviderImpl;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-direct {v0, v1}, Lcom/google/ims/ImsVideoCallProviderImpl;-><init>(Lcom/sec/ims/volte2/IImsCallSession;)V

    iput-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mImsVideoCallProvider:Lcom/google/ims/ImsVideoCallProviderImpl;

    .line 113
    return-void
.end method

.method static synthetic access$000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    return-object v0
.end method

.method static synthetic access$100(Lcom/google/ims/ImsCallSessionImpl;)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->getSessionId()I

    move-result v0

    return v0
.end method

.method static synthetic access$1000(Lcom/google/ims/ImsCallSessionImpl;)Z
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsEcbmSupport:Z

    return v0
.end method

.method static synthetic access$1002(Lcom/google/ims/ImsCallSessionImpl;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # Z

    .line 54
    iput-boolean p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsEcbmSupport:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/google/ims/ImsCallSessionImpl;II)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/google/ims/ImsCallSessionImpl;->getTtyModeFromCallType(II)I

    move-result v0

    return v0
.end method

.method static synthetic access$1200(Lcom/google/ims/ImsCallSessionImpl;I)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # I

    .line 54
    invoke-direct {p0, p1}, Lcom/google/ims/ImsCallSessionImpl;->convertErrorReasonToFw(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$1300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/IRttEventListener;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mRttEventListener:Lcom/sec/ims/IRttEventListener;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/VolteServiceModule;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/google/ims/ImsCallSessionImpl;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # Z

    .line 54
    invoke-direct {p0, p1}, Lcom/google/ims/ImsCallSessionImpl;->updateHoldToneType(Z)V

    return-void
.end method

.method static synthetic access$1600(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->getPrevInternalState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1700(Lcom/google/ims/ImsCallSessionImpl;II)Landroid/telephony/ims/ImsReasonInfo;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/google/ims/ImsCallSessionImpl;->changeCmcErrorReason(II)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1800(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/GoogleImsService;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/aidl/IImsCallSessionListener;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->getListener()Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsCallProfile;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/HandlerThread;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mHandlerThread:Landroid/os/HandlerThread;

    return-object v0
.end method

.method static synthetic access$2002(Lcom/google/ims/ImsCallSessionImpl;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # Landroid/os/HandlerThread;

    .line 54
    iput-object p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mHandlerThread:Landroid/os/HandlerThread;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/google/ims/ImsCallSessionImpl;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2102(Lcom/google/ims/ImsCallSessionImpl;Landroid/os/Handler;)Landroid/os/Handler;
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # Landroid/os/Handler;

    .line 54
    iput-object p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mHandler:Landroid/os/Handler;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/google/ims/ImsCallSessionImpl;)Lcom/google/ims/ImsVideoCallProviderImpl;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mImsVideoCallProvider:Lcom/google/ims/ImsVideoCallProviderImpl;

    return-object v0
.end method

.method static synthetic access$2300(Lcom/google/ims/ImsCallSessionImpl;IILjava/lang/String;)Landroid/telephony/ims/ImsReasonInfo;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # Ljava/lang/String;

    .line 54
    invoke-direct {p0, p1, p2, p3}, Lcom/google/ims/ImsCallSessionImpl;->changeCmcErrorReason(IILjava/lang/String;)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400()I
    .locals 1

    .line 54
    sget v0, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryTotalTimer:I

    return v0
.end method

.method static synthetic access$2402(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 54
    sput p0, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryTotalTimer:I

    return p0
.end method

.method static synthetic access$2500()I
    .locals 1

    .line 54
    sget v0, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryCounter:I

    return v0
.end method

.method static synthetic access$2502(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 54
    sput p0, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryCounter:I

    return p0
.end method

.method static synthetic access$2508()I
    .locals 2

    .line 54
    sget v0, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryCounter:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/google/ims/ImsCallSessionImpl;->mEventCallRetryCounter:I

    return v0
.end method

.method static synthetic access$2600(Lcom/google/ims/ImsCallSessionImpl;I)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # I

    .line 54
    invoke-direct {p0, p1}, Lcom/google/ims/ImsCallSessionImpl;->participantStatus(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2702(Lcom/google/ims/ImsCallSessionImpl;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # Z

    .line 54
    iput-boolean p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsConferenceParticipant:Z

    return p1
.end method

.method static synthetic access$2800(Lcom/google/ims/ImsCallSessionImpl;)Z
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsConferenceHost:Z

    return v0
.end method

.method static synthetic access$2900(Lcom/google/ims/ImsCallSessionImpl;)Lcom/android/ims/internal/IImsCallSession;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mImpl:Lcom/android/ims/internal/IImsCallSession;

    return-object v0
.end method

.method static synthetic access$300(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    return-object v0
.end method

.method static synthetic access$3000(Lcom/google/ims/ImsCallSessionImpl;)Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->getInternalState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$302(Lcom/google/ims/ImsCallSessionImpl;Lcom/sec/ims/volte2/IImsCallSession;)Lcom/sec/ims/volte2/IImsCallSession;
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # Lcom/sec/ims/volte2/IImsCallSession;

    .line 54
    iput-object p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/google/ims/ImsCallSessionImpl;ILjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # I
    .param p2, "x2"    # Ljava/lang/String;

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/google/ims/ImsCallSessionImpl;->updateConferenceStatus(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/google/ims/ImsCallSessionImpl;)V
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->updateCallProfile()V

    return-void
.end method

.method static synthetic access$500(Lcom/google/ims/ImsCallSessionImpl;)I
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mState:I

    return v0
.end method

.method static synthetic access$502(Lcom/google/ims/ImsCallSessionImpl;I)I
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # I

    .line 54
    iput p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mState:I

    return p1
.end method

.method static synthetic access$600(Lcom/google/ims/ImsCallSessionImpl;)Z
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    iget-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsCWNotified:Z

    return v0
.end method

.method static synthetic access$602(Lcom/google/ims/ImsCallSessionImpl;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;
    .param p1, "x1"    # Z

    .line 54
    iput-boolean p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsCWNotified:Z

    return p1
.end method

.method static synthetic access$700(Lcom/google/ims/ImsCallSessionImpl;)Landroid/telephony/ims/ImsStreamMediaProfile;
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->getImsStreamMediaProfile()Landroid/telephony/ims/ImsStreamMediaProfile;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$800(Lcom/google/ims/ImsCallSessionImpl;)Z
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->isEmergencyCall()Z

    move-result v0

    return v0
.end method

.method static synthetic access$900(Lcom/google/ims/ImsCallSessionImpl;)Z
    .locals 1
    .param p0, "x0"    # Lcom/google/ims/ImsCallSessionImpl;

    .line 54
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->isWifiCall()Z

    move-result v0

    return v0
.end method

.method private changeCmcErrorReason(II)Landroid/telephony/ims/ImsReasonInfo;
    .locals 1
    .param p1, "cmcType"    # I
    .param p2, "error"    # I

    .line 1729
    const-string v0, ""

    invoke-direct {p0, p1, p2, v0}, Lcom/google/ims/ImsCallSessionImpl;->changeCmcErrorReason(IILjava/lang/String;)Landroid/telephony/ims/ImsReasonInfo;

    move-result-object v0

    return-object v0
.end method

.method private changeCmcErrorReason(IILjava/lang/String;)Landroid/telephony/ims/ImsReasonInfo;
    .locals 7
    .param p1, "cmcType"    # I
    .param p2, "error"    # I
    .param p3, "errorString"    # Ljava/lang/String;

    .line 1733
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "changeCmcErrorReason cmcType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " errorString: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1734
    new-instance v0, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {p0, p2}, Lcom/google/ims/ImsCallSessionImpl;->convertErrorReasonToFw(I)I

    move-result v2

    invoke-direct {v0, v2, p2, p3}, Landroid/telephony/ims/ImsReasonInfo;-><init>(IILjava/lang/String;)V

    .line 1736
    .local v0, "reasonInfo":Landroid/telephony/ims/ImsReasonInfo;
    const/16 v2, 0x45b

    const/16 v3, 0x579

    const/4 v4, 0x1

    if-ne p1, v4, :cond_2

    .line 1737
    if-eq p2, v2, :cond_1

    if-ne p2, v3, :cond_0

    goto :goto_0

    .line 1742
    :cond_0
    const-string/jumbo v2, "undefined error for PD"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 1739
    :cond_1
    :goto_0
    const/16 v2, 0x1f5

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1740
    const/16 v2, 0xc8

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto/16 :goto_1

    .line 1744
    :cond_2
    const/4 v4, 0x2

    if-ne p1, v4, :cond_b

    .line 1745
    const/16 v4, 0x14d

    const/16 v5, 0x194

    if-ne p2, v5, :cond_3

    const-string v6, "PD_NOT_REGISTERED"

    invoke-virtual {v6, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1746
    iput v4, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1747
    const/16 v2, 0x1771

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto/16 :goto_1

    .line 1748
    :cond_3
    if-ne p2, v5, :cond_4

    const-string v5, "SD_NOT_REGISTERED"

    invoke-virtual {v5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1749
    iput v4, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1750
    const/16 v2, 0x1774

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto/16 :goto_1

    .line 1751
    :cond_4
    const/16 v4, 0x1e0

    const/16 v5, 0x160

    if-ne p2, v4, :cond_5

    const-string v4, "REJECT_REASON_PD_UNREACHABLE"

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1752
    iput v5, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1753
    const/16 v2, 0x1772

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto :goto_1

    .line 1754
    :cond_5
    const/16 v4, 0x1e6

    if-ne p2, v4, :cond_6

    sget-object v6, Lcom/sec/internal/ims/util/SipErrorBase;->E911_NOT_ALLOWED_ON_SD:Lcom/sec/ims/util/SipError;

    invoke-virtual {v6}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1755
    iput v5, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1756
    const/16 v2, 0x1773

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto :goto_1

    .line 1757
    :cond_6
    if-ne p2, v3, :cond_7

    .line 1758
    iput v5, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1759
    iput v3, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto :goto_1

    .line 1760
    :cond_7
    const/16 v3, 0x19f

    if-ne p2, v3, :cond_8

    const-string v3, "SD_NOT_SUPPORTED_VT"

    invoke-virtual {v3, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1761
    iput v5, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1762
    const/16 v2, 0x1775

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto :goto_1

    .line 1763
    :cond_8
    if-ne p2, v2, :cond_9

    .line 1764
    iput v5, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1765
    const/16 v2, 0x1776

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto :goto_1

    .line 1766
    :cond_9
    if-ne p2, v4, :cond_a

    const-string v2, "PD_CALL_EXISTS_ON_THE_OTHER_SLOT"

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1767
    iput v5, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    .line 1768
    const/16 v2, 0x177b

    iput v2, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    goto :goto_1

    .line 1770
    :cond_a
    const-string/jumbo v2, "undefined error for SD"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1773
    :cond_b
    const-string/jumbo v2, "unexpected cmcType"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1775
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "changeCmcErrorReason mCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Landroid/telephony/ims/ImsReasonInfo;->mCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", mExtraCode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Landroid/telephony/ims/ImsReasonInfo;->mExtraCode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1777
    return-object v0
.end method

.method private convertDtmfToCode(C)I
    .locals 1
    .param p1, "c"    # C

    .line 664
    const/16 v0, 0x30

    if-lt p1, v0, :cond_0

    const/16 v0, 0x39

    if-gt p1, v0, :cond_0

    add-int/lit8 v0, p1, -0x30

    return v0

    .line 665
    :cond_0
    const/16 v0, 0x2a

    if-ne p1, v0, :cond_1

    const/16 v0, 0xa

    return v0

    .line 666
    :cond_1
    const/16 v0, 0x23

    if-ne p1, v0, :cond_2

    const/16 v0, 0xb

    return v0

    .line 668
    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method private convertEndReasonFromFW(I)I
    .locals 3
    .param p1, "reason"    # I

    .line 1710
    move v0, p1

    .line 1711
    .local v0, "endReason":I
    const/16 v1, 0x1f5

    if-eq p1, v1, :cond_2

    const/16 v1, 0xfa3

    if-eq p1, v1, :cond_1

    const/16 v1, 0xfa5

    if-eq p1, v1, :cond_0

    .line 1722
    const-string v1, "ImsCallSessionImpl"

    const-string v2, "convertEndReasonFromFW : no convert"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1719
    :cond_0
    const/16 v0, 0x1a

    .line 1720
    goto :goto_0

    .line 1716
    :cond_1
    const/16 v0, 0x14

    .line 1717
    goto :goto_0

    .line 1713
    :cond_2
    const/4 v0, 0x5

    .line 1714
    nop

    .line 1725
    :goto_0
    return v0
.end method

.method private convertErrorReasonToFw(I)I
    .locals 2
    .param p1, "error"    # I

    .line 1553
    move v0, p1

    .line 1554
    .local v0, "errReason":I
    const/16 v1, 0x17d

    if-eq p1, v1, :cond_3

    const/16 v1, 0x17e

    if-eq p1, v1, :cond_3

    const/16 v1, 0x457

    if-eq p1, v1, :cond_2

    const/16 v1, 0x458

    if-eq p1, v1, :cond_2

    const/16 v1, 0xbc1

    if-eq p1, v1, :cond_1

    const/16 v1, 0xbc2

    if-eq p1, v1, :cond_0

    sparse-switch p1, :sswitch_data_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    packed-switch p1, :pswitch_data_3

    packed-switch p1, :pswitch_data_4

    goto/16 :goto_0

    .line 1654
    :pswitch_0
    const/16 v0, 0x92

    .line 1655
    goto/16 :goto_0

    .line 1651
    :pswitch_1
    const/16 v0, 0xfa5

    .line 1652
    goto/16 :goto_0

    .line 1639
    :pswitch_2
    const/16 v0, 0x3f8

    .line 1640
    goto/16 :goto_0

    .line 1608
    :pswitch_3
    const/16 v0, 0x161

    .line 1609
    goto :goto_0

    .line 1605
    :pswitch_4
    const/16 v0, 0x160

    .line 1606
    goto :goto_0

    .line 1597
    :pswitch_5
    const/16 v0, 0x15f

    .line 1598
    goto :goto_0

    .line 1593
    :pswitch_6
    const/16 v0, 0x153

    .line 1594
    goto :goto_0

    .line 1569
    :pswitch_7
    const/16 v0, 0x156

    .line 1570
    goto :goto_0

    .line 1566
    :pswitch_8
    const/16 v0, 0x5eb

    .line 1567
    goto :goto_0

    .line 1563
    :pswitch_9
    const/16 v0, 0x14c

    .line 1564
    goto :goto_0

    .line 1648
    :sswitch_0
    const/16 v0, 0x7a

    .line 1649
    goto :goto_0

    .line 1625
    :sswitch_1
    const/16 v0, 0xca

    .line 1626
    goto :goto_0

    .line 1642
    :sswitch_2
    const/16 v0, 0x57f

    .line 1643
    goto :goto_0

    .line 1645
    :sswitch_3
    const/16 v0, 0xc2b

    .line 1646
    goto :goto_0

    .line 1574
    :pswitch_a
    :sswitch_4
    const/16 v0, 0x154

    .line 1575
    goto :goto_0

    .line 1611
    :sswitch_5
    const/16 v0, 0x169

    .line 1612
    goto :goto_0

    .line 1590
    :pswitch_b
    :sswitch_6
    const/16 v0, 0x152

    .line 1591
    goto :goto_0

    .line 1602
    :pswitch_c
    :sswitch_7
    const/16 v0, 0x162

    .line 1603
    goto :goto_0

    .line 1586
    :sswitch_8
    const/16 v0, 0x151

    .line 1587
    goto :goto_0

    .line 1583
    :sswitch_9
    const/16 v0, 0x1f8

    .line 1584
    goto :goto_0

    .line 1580
    :sswitch_a
    const/16 v0, 0x14e

    .line 1581
    goto :goto_0

    .line 1577
    :sswitch_b
    const/16 v0, 0x14f

    .line 1578
    goto :goto_0

    .line 1560
    :sswitch_c
    const/16 v0, 0x14b

    .line 1561
    goto :goto_0

    .line 1622
    :sswitch_d
    const/16 v0, 0x1fe

    .line 1623
    goto :goto_0

    .line 1619
    :sswitch_e
    const/16 v0, 0x1f5

    .line 1620
    goto :goto_0

    .line 1632
    :cond_0
    :pswitch_d
    :sswitch_f
    const/16 v0, 0x3f6

    .line 1633
    goto :goto_0

    .line 1636
    :cond_1
    :pswitch_e
    const/16 v0, 0x57c

    .line 1637
    goto :goto_0

    .line 1615
    :cond_2
    const/16 v0, 0x4b1

    .line 1616
    goto :goto_0

    .line 1557
    :cond_3
    const/16 v0, 0x2328

    .line 1558
    nop

    .line 1661
    :goto_0
    return v0

    :sswitch_data_0
    .sparse-switch
        0xc8 -> :sswitch_e
        0xd2 -> :sswitch_d
        0xdc -> :sswitch_e
        0x190 -> :sswitch_c
        0x198 -> :sswitch_b
        0x19f -> :sswitch_a
        0x1e0 -> :sswitch_9
        0x1e4 -> :sswitch_8
        0x244 -> :sswitch_7
        0x258 -> :sswitch_6
        0x25b -> :sswitch_5
        0x25e -> :sswitch_4
        0x451 -> :sswitch_3
        0x6a7 -> :sswitch_2
        0x70a -> :sswitch_1
        0x9cf -> :sswitch_0
        0xbb9 -> :sswitch_f
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x193
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_a
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1e6
        :pswitch_b
        :pswitch_6
        :pswitch_a
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1f4
        :pswitch_5
        :pswitch_5
        :pswitch_c
        :pswitch_4
        :pswitch_3
        :pswitch_c
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x9c8
        :pswitch_d
        :pswitch_e
        :pswitch_2
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x1777
        :pswitch_d
        :pswitch_d
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private convertRejectReasonFromFW(I)I
    .locals 2
    .param p1, "reason"    # I

    .line 1666
    const/16 v0, 0x70

    if-eq p1, v0, :cond_5

    const/16 v0, 0x8e

    if-eq p1, v0, :cond_4

    const/16 v0, 0x90

    if-eq p1, v0, :cond_3

    const/16 v0, 0x152

    if-eq p1, v0, :cond_2

    const/16 v0, 0x154

    if-eq p1, v0, :cond_1

    const/16 v0, 0xfa7

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 1697
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convertRejectReasonFromFW : reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "handle as default(-1)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1698
    const/4 v0, -0x1

    .local v0, "rejectReason":I
    goto :goto_0

    .line 1687
    .end local v0    # "rejectReason":I
    :pswitch_0
    const/16 v0, 0xc

    .line 1688
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1668
    .end local v0    # "rejectReason":I
    :pswitch_1
    const/4 v0, 0x3

    .line 1669
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1691
    .end local v0    # "rejectReason":I
    :pswitch_2
    const/16 v0, 0xd

    .line 1692
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1694
    .end local v0    # "rejectReason":I
    :cond_0
    const/16 v0, 0xf

    .line 1695
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1681
    .end local v0    # "rejectReason":I
    :cond_1
    const/16 v0, 0x9

    .line 1682
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1684
    .end local v0    # "rejectReason":I
    :cond_2
    const/4 v0, 0x2

    .line 1685
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1678
    .end local v0    # "rejectReason":I
    :cond_3
    const/16 v0, 0x8

    .line 1679
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1675
    .end local v0    # "rejectReason":I
    :cond_4
    const/4 v0, 0x7

    .line 1676
    .restart local v0    # "rejectReason":I
    goto :goto_0

    .line 1672
    .end local v0    # "rejectReason":I
    :cond_5
    :pswitch_3
    const/4 v0, 0x6

    .line 1673
    .restart local v0    # "rejectReason":I
    nop

    .line 1706
    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x1f6
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method

.method private getImsStreamMediaProfile()Landroid/telephony/ims/ImsStreamMediaProfile;
    .locals 11

    .line 739
    const/4 v6, 0x3

    .line 740
    .local v6, "audioDirection":I
    const/4 v7, -0x1

    .line 741
    .local v7, "videoDirection":I
    const/4 v8, 0x2

    .line 742
    .local v8, "audioQuality":I
    const/4 v9, 0x0

    .line 744
    .local v9, "videoQuality":I
    new-instance v10, Landroid/telephony/ims/ImsStreamMediaProfile;

    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v0, v0, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    .line 745
    invoke-virtual {v0}, Landroid/telephony/ims/ImsStreamMediaProfile;->getRttMode()I

    move-result v5

    move-object v0, v10

    move v1, v8

    move v2, v6

    move v3, v9

    move v4, v7

    invoke-direct/range {v0 .. v5}, Landroid/telephony/ims/ImsStreamMediaProfile;-><init>(IIIII)V

    .line 744
    return-object v10
.end method

.method private getInternalState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-nez v0, :cond_0

    .line 207
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->Idle:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 210
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->values()[Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getCallStateOrdinal()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method private getListener()Landroid/telephony/ims/aidl/IImsCallSessionListener;
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    return-object v0
.end method

.method private getPrevInternalState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-nez v0, :cond_0

    .line 215
    sget-object v0, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->Idle:Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    return-object v0

    .line 218
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->values()[Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getPrevCallStateOrdinal()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method private getSessionId()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-nez v0, :cond_0

    .line 131
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "call session was not exists"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    const/4 v0, -0x1

    return v0

    .line 134
    :cond_0
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v0

    return v0
.end method

.method private getTtyModeFromCallType(II)I
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "callType"    # I

    .line 1999
    const/4 v0, 0x0

    .line 2000
    .local v0, "ttyModeFromCallType":I
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-nez v1, :cond_0

    .line 2001
    return v0

    .line 2004
    :cond_0
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getTtyMode(I)I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 2006
    .local v1, "isTtySettingOff":Z
    :goto_0
    if-eqz v1, :cond_2

    .line 2007
    packed-switch p2, :pswitch_data_0

    .line 2018
    const/4 v0, 0x0

    goto :goto_1

    .line 2015
    :pswitch_0
    const/4 v0, 0x3

    .line 2016
    goto :goto_1

    .line 2012
    :pswitch_1
    const/4 v0, 0x2

    .line 2013
    goto :goto_1

    .line 2009
    :pswitch_2
    const/4 v0, 0x1

    .line 2023
    :cond_2
    :goto_1
    return v0

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private inviteParticipants(I)V
    .locals 5
    .param p1, "participantId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 495
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 496
    const-string v0, "call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 498
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInviteParticipantsRequestFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 500
    :cond_0
    return-void

    .line 504
    :cond_1
    :try_start_0
    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IImsCallSession;->inviteParticipants(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 510
    goto :goto_0

    .line 505
    :catch_0
    move-exception v0

    .line 506
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "inviteParticipants failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_2

    .line 508
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInviteParticipantsRequestFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 511
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method

.method private isEmergencyCall()Z
    .locals 3

    .line 721
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isEmergencyCall, extra = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 722
    const-string v2, "e_call"

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", serviceType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget v1, v1, Landroid/telephony/ims/ImsCallProfile;->mServiceType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 721
    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v0, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget v0, v0, Landroid/telephony/ims/ImsCallProfile;->mServiceType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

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

.method private isWifiCall()Z
    .locals 3

    .line 729
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isWifiCall RAT : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v2, "CallRadioTech"

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 730
    const/16 v0, 0x12

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private participantStatus(I)Ljava/lang/String;
    .locals 1
    .param p1, "status"    # I

    .line 1980
    packed-switch p1, :pswitch_data_0

    .line 1994
    const-string/jumbo v0, "pending"

    return-object v0

    .line 1992
    :pswitch_0
    const-string v0, "muted-via-focus"

    return-object v0

    .line 1990
    :pswitch_1
    const-string v0, "alerting"

    return-object v0

    .line 1988
    :pswitch_2
    const-string v0, "disconnected"

    return-object v0

    .line 1986
    :pswitch_3
    const-string v0, "disconnecting"

    return-object v0

    .line 1984
    :pswitch_4
    const-string v0, "connected"

    return-object v0

    .line 1982
    :pswitch_5
    const-string v0, "dialing-out"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private setCallProfile(I)V
    .locals 4
    .param p1, "capability"    # I

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setCallProfile, capability = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 157
    .local v0, "p":Landroid/os/Parcel;
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/telephony/ims/ImsCallProfile;->writeToParcel(Landroid/os/Parcel;I)V

    .line 158
    and-int/lit8 v1, p1, 0x1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    .line 159
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 160
    sget-object v1, Landroid/telephony/ims/ImsCallProfile;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, v0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/ims/ImsCallProfile;

    iput-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mLocalCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 161
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mLocalCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget v3, v3, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    iput v3, v1, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    .line 162
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mLocalCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v3, v3, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1, v3}, Landroid/telephony/ims/ImsStreamMediaProfile;->copyFrom(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 164
    :cond_0
    and-int/lit8 v1, p1, 0x2

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    .line 165
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 166
    sget-object v1, Landroid/telephony/ims/ImsCallProfile;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, v0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/ims/ImsCallProfile;

    iput-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mRemoteCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 167
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mRemoteCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget v2, v2, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    iput v2, v1, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    .line 168
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mRemoteCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v1, v1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v2, v2, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsStreamMediaProfile;->copyFrom(Landroid/telephony/ims/ImsStreamMediaProfile;)V

    .line 170
    :cond_1
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 171
    return-void
.end method

.method private updateCallProfile()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1781
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const-string v1, "ImsCallSessionImpl"

    if-eqz v0, :cond_11

    .line 1786
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1787
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    .line 1788
    .local v2, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    if-nez v2, :cond_0

    .line 1789
    const-string v3, "CallProfile is null"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1790
    return-void

    .line 1793
    :cond_0
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getHDIcon()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v3, v6, :cond_1

    .line 1794
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iput v5, v3, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    goto :goto_0

    .line 1796
    :cond_1
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iput v4, v3, Landroid/telephony/ims/ImsCallProfile;->mRestrictCause:I

    .line 1799
    :goto_0
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v3

    const-string v7, "dialstring"

    const-string v8, "conference"

    const-string v9, "cnap"

    const-string v10, "oir"

    const/4 v11, 0x2

    if-eqz v3, :cond_3

    .line 1800
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v8, v6}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1801
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v7, v6}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1803
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1804
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v3

    .line 1805
    .local v3, "number":Ljava/lang/String;
    const/4 v5, 0x0

    .line 1807
    .local v5, "oir":I
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v7, v3}, Lcom/google/ims/GoogleImsService;->getOirExtraFromDialingNumber(Ljava/lang/String;)I

    move-result v5

    .line 1808
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v7, v10, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1809
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v7, v9, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1810
    .end local v3    # "number":Ljava/lang/String;
    .end local v5    # "oir":I
    goto :goto_2

    .line 1811
    :cond_2
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v10, v11}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1813
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v9, v11}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    goto :goto_2

    .line 1817
    :cond_3
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v8, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1818
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1820
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v3

    .line 1821
    .restart local v3    # "number":Ljava/lang/String;
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v5

    .line 1823
    .local v5, "Pletteting":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 1824
    const-string/jumbo v3, "unknown"

    .line 1827
    :cond_4
    const/4 v7, 0x0

    .line 1828
    .local v7, "oir":I
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v8, :cond_5

    .line 1829
    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v8, v5}, Lcom/google/ims/GoogleImsService;->getOirExtraFromDialingNumberForDcm(Ljava/lang/String;)I

    move-result v7

    goto :goto_1

    .line 1831
    :cond_5
    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v8, v3}, Lcom/google/ims/GoogleImsService;->getOirExtraFromDialingNumber(Ljava/lang/String;)I

    move-result v7

    .line 1833
    :goto_1
    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v8, v10, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1834
    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v8, v9, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1837
    .end local v3    # "number":Ljava/lang/String;
    .end local v5    # "Pletteting":Ljava/lang/String;
    .end local v7    # "oir":I
    :goto_2
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getNumberPlus()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v6

    const-string v7, "com.samsung.telephony.extra.IS_TWO_PHONE_MODE"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1838
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getPhotoRing()Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.samsung.telephony.extra.PHOTO_RING_AVAILABLE"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1839
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getAlertInfo()Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.samsung.telephony.extra.ALERT_INFO"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1840
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getNumberPlus()Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.samsung.telephony.extra.DUAL_NUMBER"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1841
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getConferenceSupported()Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.samsung.telephony.extra.SKT_CONFERENCE_CALL_SUPPORT"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1843
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v3

    const-string v5, "1"

    const-string v7, "0"

    if-eqz v3, :cond_7

    .line 1844
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v8

    const-string v9, "com.samsung.telephony.extra.CALL_FORWARDING_REDIRECT_NUMBER"

    invoke-virtual {v3, v9, v8}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1845
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getHistoryInfo()Ljava/lang/String;

    move-result-object v3

    const-string v8, "anonymous"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const-string v8, "com.samsung.telephony.extra.CALL_FORWARDING_PRESENTATION"

    if-eqz v3, :cond_6

    .line 1846
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v8, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1848
    :cond_6
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v8, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1852
    :cond_7
    :goto_3
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getLineMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 1853
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getLineMsisdn()Ljava/lang/String;

    move-result-object v8

    const-string v9, "com.samsung.telephony.extra.LINE_MSISDN"

    invoke-virtual {v3, v9, v8}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1856
    :cond_8
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getSipCallId()Ljava/lang/String;

    move-result-object v8

    const-string v9, "com.samsung.telephony.extra.SIP_CALL_ID"

    invoke-virtual {v3, v9, v8}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1857
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getIsFocus()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v8, "com.samsung.telephony.extra.MT_CONFERENCE"

    invoke-virtual {v3, v8, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1859
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDirection()I

    move-result v3

    const-string v5, "oi"

    if-nez v3, :cond_9

    .line 1860
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v3

    if-ne v3, v11, :cond_c

    .line 1861
    const-string v3, "CMC SD MO. Replace EXTRA_OI with letteringText"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1862
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1865
    :cond_9
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_a

    .line 1866
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v8

    const-string v9, "+82"

    invoke-static {v8, v9, v7}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->removeUriPlusPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1867
    :cond_a
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isAus()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 1868
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v8

    const-string v9, "+61"

    invoke-static {v8, v9, v7}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->removeUriPlusPrefix(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 1869
    :cond_b
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v3, v5}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 1870
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1873
    :cond_c
    :goto_4
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v3

    if-ne v3, v11, :cond_d

    .line 1874
    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDirection()I

    move-result v3

    if-nez v3, :cond_d

    .line 1875
    const-string v3, "CMC SD MO. Do not update cna"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 1877
    :cond_d
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getLetteringText()Ljava/lang/String;

    move-result-object v5

    const-string v7, "cna"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1880
    :goto_5
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v5

    invoke-static {v5}, Lcom/google/ims/internal/DataTypeConvertor;->convertToGoogleCallType(I)I

    move-result v5

    iput v5, v3, Landroid/telephony/ims/ImsCallProfile;->mCallType:I

    .line 1881
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v5

    invoke-static {v5}, Lcom/google/ims/internal/DataTypeConvertor;->convertToGoogleMediaProfile(Lcom/sec/ims/volte2/data/MediaProfile;)Landroid/telephony/ims/ImsStreamMediaProfile;

    move-result-object v5

    iput-object v5, v3, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    .line 1883
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->hasRemoteVideoCapa()Z

    move-result v5

    const-string v7, "call_mode_changeable"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1884
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->isVideoCRBT()Z

    move-result v5

    const-string v7, "com.samsung.telephony.extra.VIDEO_CRBT"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1885
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v3

    const-string v5, "CallRadioTech"

    if-ne v3, v11, :cond_e

    .line 1886
    const-string/jumbo v3, "set EXTRA_CALL_RAT_TYPE as RIL_RADIO_TECHNOLOGY_LTE due to call icon in callend screen"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1887
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const/16 v7, 0xe

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 1889
    :cond_e
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getRadioTech()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v5, v7}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1891
    :goto_6
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v7}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isVolteSupportECT(I)Z

    move-result v5

    const-string v7, "com.samsung.telephony.extra.CAN_TRANSFER_CALL"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1892
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getDirection()I

    move-result v5

    const-string v7, "com.samsung.telephony.extra.CALL_DIRECTION"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1893
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getAudioRxTrackId()I

    move-result v5

    const-string v7, "com.samsung.telephony.extra.AUDIO_RX_TRACK_ID"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1894
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getFeatureCaps()Ljava/lang/String;

    move-result-object v5

    const-string v7, "feature_caps"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 1895
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Feature-Caps: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getFeatureCaps()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1898
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getRecordState()I

    move-result v5

    const-string v7, "com.samsung.telephony.extra.VT_RECORDING_STATE"

    invoke-virtual {v3, v7, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 1899
    iget-boolean v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsEcbmSupport:Z

    if-eqz v3, :cond_f

    .line 1900
    const-string/jumbo v3, "set EXTRA_IMS_ECM_SUPPORT"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1901
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v3, "imsEcmSupport"

    invoke-virtual {v1, v3, v6}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 1904
    :cond_f
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->isMdecRegExist(I)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1905
    invoke-direct {p0, v2}, Lcom/google/ims/ImsCallSessionImpl;->updateCmcCallExtras(Lcom/sec/ims/volte2/data/CallProfile;)V

    .line 1907
    :cond_10
    invoke-direct {p0, v4}, Lcom/google/ims/ImsCallSessionImpl;->setCallProfile(I)V

    .line 1908
    return-void

    .line 1782
    .end local v0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v2    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_11
    const-string v0, "call session was not exists"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1783
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method private updateCmcCallExtras(Lcom/sec/ims/volte2/data/CallProfile;)V
    .locals 10
    .param p1, "cp"    # Lcom/sec/ims/volte2/data/CallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1502
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v0, v0, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    const-string v1, "OemCallExtras"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "com.samsung.telephony.extra.CMC_CS_DTMF_KEY"

    if-eqz v0, :cond_0

    .line 1503
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v0, v0, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 1504
    .local v0, "oemExtras":Landroid/os/Bundle;
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 1505
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v3, v3, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    invoke-virtual {v3, v1}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    goto :goto_0

    .line 1507
    .end local v0    # "oemExtras":Landroid/os/Bundle;
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1510
    .restart local v0    # "oemExtras":Landroid/os/Bundle;
    :goto_0
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getMdecType()I

    move-result v3

    .line 1511
    .local v3, "mdecType":I
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v4}, Lcom/sec/ims/volte2/IImsCallSession;->getSessionId()I

    move-result v4

    .line 1513
    .local v4, "sessionId":I
    const-string v5, "com.samsung.telephony.extra.CMC_TYPE"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1514
    const-string v5, "com.samsung.telephony.extra.CMC_SESSION_ID"

    invoke-virtual {v0, v5, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1515
    const/4 v5, 0x1

    const-string v6, "ImsCallSessionImpl"

    if-ne v3, v5, :cond_4

    .line 1516
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getDialingNumber()Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.samsung.telephony.extra.CMC_DIAL_TO"

    invoke-virtual {v0, v7, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1517
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDtmfKey()I

    move-result v5

    .line 1518
    .local v5, "dtmfKey":I
    const/4 v7, -0x1

    if-le v5, v7, :cond_5

    const/16 v7, 0xc

    if-ge v5, v7, :cond_5

    .line 1519
    const/4 v7, 0x0

    .line 1520
    .local v7, "keyChar":C
    if-ltz v5, :cond_1

    const/16 v8, 0x9

    if-gt v5, v8, :cond_1

    .line 1521
    add-int/lit8 v8, v5, 0x30

    int-to-char v7, v8

    goto :goto_1

    .line 1522
    :cond_1
    const/16 v8, 0xa

    if-ne v5, v8, :cond_2

    .line 1523
    const/16 v7, 0x2a

    goto :goto_1

    .line 1524
    :cond_2
    const/16 v8, 0xb

    if-ne v5, v8, :cond_3

    .line 1525
    const/16 v7, 0x23

    .line 1527
    :cond_3
    :goto_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Dtmf keyChar: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1528
    invoke-static {v7}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v2, v8}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1530
    .end local v5    # "dtmfKey":I
    .end local v7    # "keyChar":C
    :cond_4
    const/4 v2, 0x2

    if-ne v3, v2, :cond_5

    .line 1531
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CMC_PD_CALL_CONNECT_TIME : "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcCallTime()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1532
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcCallTime()Ljava/lang/String;

    move-result-object v2

    const-string v5, "com.samsung.telephony.extra.CMC_PD_CALL_CONNECT_TIME"

    invoke-virtual {v0, v5, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1530
    :cond_5
    :goto_2
    nop

    .line 1535
    :goto_3
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getReplaceSipCallId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 1537
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v2

    const-string v5, "com.samsung.telephony.extra.CMC_DEVICE_ID_BY_SD"

    invoke-virtual {v0, v5, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1538
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CMC_DEVICE_ID_BY_SD: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 1539
    :cond_6
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 1540
    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v2

    const-string v5, "com.samsung.telephony.extra.CMC_DEVICE_ID"

    invoke-virtual {v0, v5, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1541
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CMC:com.samsung.telephony.extra.CMC_DEVICE_ID : "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/volte2/data/CallProfile;->getCmcDeviceId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1544
    :cond_7
    :goto_4
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v2, v2, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    invoke-virtual {v2, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1545
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v1

    if-nez v1, :cond_8

    .line 1546
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateCmcCallExtras OemCallExtras: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 1548
    :cond_8
    const-string/jumbo v1, "updateCmcCallExtras OemCallExtras: xxxx"

    invoke-static {v6, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    :goto_5
    return-void
.end method

.method private updateConferenceStatus(ILjava/lang/String;)V
    .locals 3
    .param p1, "callId"    # I
    .param p2, "status"    # Ljava/lang/String;

    .line 749
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "update conf status callId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsCallSessionImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    const-string v0, "disconnected"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 752
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    const-string v1, "REMOTE"

    invoke-virtual {v0, p1, p2, v1}, Lcom/google/ims/GoogleImsService;->updateParticipant(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 754
    :cond_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v0, p1, p2}, Lcom/google/ims/GoogleImsService;->updateParticipant(ILjava/lang/String;)V

    .line 758
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v0}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v0

    .line 759
    .local v0, "host":Lcom/google/ims/ImsCallSessionImpl;
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v1, v2}, Lcom/google/ims/GoogleImsService;->updateSecConferenceInfo(Landroid/telephony/ims/ImsCallProfile;)V

    .line 761
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-nez v1, :cond_1

    .line 762
    if-eqz v0, :cond_2

    invoke-direct {v0}, Lcom/google/ims/ImsCallSessionImpl;->getListener()Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 763
    invoke-direct {v0}, Lcom/google/ims/ImsCallSessionImpl;->getListener()Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-interface {v1, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 764
    invoke-direct {v0}, Lcom/google/ims/ImsCallSessionImpl;->getListener()Landroid/telephony/ims/aidl/IImsCallSessionListener;

    move-result-object v1

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v2}, Lcom/google/ims/GoogleImsService;->getImsConferenceState()Landroid/telephony/ims/ImsConferenceState;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionConferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V

    goto :goto_1

    .line 767
    :cond_1
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-interface {v1, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionUpdated(Landroid/telephony/ims/ImsCallProfile;)V

    .line 768
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v2}, Lcom/google/ims/GoogleImsService;->getImsConferenceState()Landroid/telephony/ims/ImsConferenceState;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionConferenceStateUpdated(Landroid/telephony/ims/ImsConferenceState;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 772
    .end local v0    # "host":Lcom/google/ims/ImsCallSessionImpl;
    :cond_2
    :goto_1
    goto :goto_2

    .line 770
    :catch_0
    move-exception v0

    .line 771
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 773
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    return-void
.end method

.method private updateHoldToneType(Z)V
    .locals 2
    .param p1, "localHoldTone"    # Z

    .line 1911
    if-eqz p1, :cond_0

    .line 1912
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v0, v0, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    const/4 v1, 0x0

    iput v1, v0, Landroid/telephony/ims/ImsStreamMediaProfile;->mAudioDirection:I

    .line 1914
    :cond_0
    return-void
.end method


# virtual methods
.method public accept(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .locals 8
    .param p1, "callType"    # I
    .param p2, "profile"    # Landroid/telephony/ims/ImsStreamMediaProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 375
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 376
    const-string v0, "accept call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 378
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 380
    :cond_0
    return-void

    .line 383
    :cond_1
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    .line 384
    .local v0, "incomingCallType":I
    invoke-static {p1}, Lcom/google/ims/internal/DataTypeConvertor;->convertToSecCallType(I)I

    move-result v3

    .line 387
    .local v3, "answerCallType":I
    invoke-static {v0}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isTtyCall(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 388
    move v3, v0

    .line 391
    :cond_2
    new-instance v4, Lcom/sec/ims/volte2/data/CallProfile;

    invoke-direct {v4}, Lcom/sec/ims/volte2/data/CallProfile;-><init>()V

    .line 392
    .local v4, "answerCallProfile":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v4, v3}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 393
    invoke-virtual {v4}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v5

    iget v6, p2, Landroid/telephony/ims/ImsStreamMediaProfile;->mRttMode:I

    invoke-virtual {v5, v6}, Lcom/sec/ims/volte2/data/MediaProfile;->setRttMode(I)V

    .line 396
    :try_start_0
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v5, v4}, Lcom/sec/ims/volte2/IImsCallSession;->accept(Lcom/sec/ims/volte2/data/CallProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 402
    goto :goto_0

    .line 397
    :catch_0
    move-exception v5

    .line 398
    .local v5, "e":Landroid/os/RemoteException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "accept failed!! "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_3

    .line 400
    new-instance v6, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v7, 0x67

    invoke-direct {v6, v7, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v6}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 403
    .end local v5    # "e":Landroid/os/RemoteException;
    :cond_3
    :goto_0
    return-void
.end method

.method public cancelTransferCall()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1962
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-eqz v0, :cond_0

    .line 1966
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->cancelTransfer()V

    .line 1967
    return-void

    .line 1963
    :cond_0
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "call session was not exists"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1964
    new-instance v0, Landroid/os/RemoteException;

    invoke-direct {v0}, Landroid/os/RemoteException;-><init>()V

    throw v0
.end method

.method public close()V
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    iget v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallIdInt:I

    invoke-virtual {v0, v1}, Lcom/google/ims/GoogleImsService;->onCallClosed(I)V

    .line 118
    return-void
.end method

.method public consultativeTransferCall(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "bgCallId"    # I
    .param p2, "targetNumber"    # Ljava/lang/String;
    .param p3, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1971
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1972
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1973
    :cond_0
    const-string v1, "ImsCallSessionImpl"

    const-string/jumbo v2, "targetNumber was not exists"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1974
    new-instance v1, Landroid/os/RemoteException;

    const-string v2, "consultativeTransferCall not support"

    invoke-direct {v1, v2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1976
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v2}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v2

    invoke-virtual {v1, v2, p1, p2, p3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->consultativeTransferCall(IILjava/lang/String;Ljava/lang/String;)V

    .line 1977
    return-void
.end method

.method public deflect(Ljava/lang/String;)V
    .locals 0
    .param p1, "deflectNumber"    # Ljava/lang/String;

    .line 1953
    return-void
.end method

.method public extendToConference([Ljava/lang/String;)V
    .locals 5
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 595
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 596
    const-string v0, "call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 598
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionConferenceExtendFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 600
    :cond_0
    return-void

    .line 604
    :cond_1
    :try_start_0
    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IImsCallSession;->extendToConference([Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 610
    goto :goto_0

    .line 605
    :catch_0
    move-exception v0

    .line 606
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "extendToConference failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_2

    .line 608
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionConferenceExtendFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 611
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method

.method public getCallId()Ljava/lang/String;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallId:Ljava/lang/String;

    return-object v0
.end method

.method public getCallIdInt()I
    .locals 1

    .line 126
    iget v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallIdInt:I

    return v0
.end method

.method public getCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    return-object v0
.end method

.method public getLocalCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .locals 4

    .line 144
    const/4 v0, 0x3

    .line 145
    .local v0, "callType":I
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v2, "call_mode_changeable"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 146
    .local v1, "modifiable":Z
    if-nez v1, :cond_0

    .line 147
    const/4 v0, 0x2

    .line 149
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getLocalCallProfile, modifiable = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", callType = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ImsCallSessionImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mLocalCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iput v0, v2, Landroid/telephony/ims/ImsCallProfile;->mCallType:I

    .line 151
    return-object v2
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .line 187
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_0

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " can\'t get due to session is not exists"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    return-object v1

    .line 192
    :cond_0
    const-string v0, "RawInviteMessage"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 194
    :try_start_0
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getIncomingInviteRawSip()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 195
    :catch_0
    move-exception v0

    .line 196
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " can\'t get due to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    return-object v1

    .line 201
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not defined property"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    return-object v1
.end method

.method public getRemoteCallProfile()Landroid/telephony/ims/ImsCallProfile;
    .locals 4

    .line 175
    const/4 v0, 0x3

    .line 176
    .local v0, "callType":I
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v2, "call_mode_changeable"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 177
    .local v1, "modifiable":Z
    if-nez v1, :cond_0

    .line 178
    const/4 v0, 0x2

    .line 180
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getRemoteCallProfile, modifiable = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", callType = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ImsCallSessionImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mRemoteCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iput v0, v2, Landroid/telephony/ims/ImsCallProfile;->mCallType:I

    .line 182
    return-object v2
.end method

.method public getState()I
    .locals 1

    .line 223
    iget-boolean v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsConferenceParticipant:Z

    if-eqz v0, :cond_0

    .line 224
    const/16 v0, 0x8

    return v0

    .line 227
    :cond_0
    iget v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mState:I

    return v0
.end method

.method public getVideoCallProvider()Lcom/android/ims/internal/IImsVideoCallProvider;
    .locals 1

    .line 735
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mImsVideoCallProvider:Lcom/google/ims/ImsVideoCallProviderImpl;

    return-object v0
.end method

.method public hold(Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .locals 5
    .param p1, "profile"    # Landroid/telephony/ims/ImsStreamMediaProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 453
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 454
    const-string v0, "call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 456
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionHoldFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 458
    :cond_0
    return-void

    .line 462
    :cond_1
    :try_start_0
    new-instance v0, Lcom/sec/ims/volte2/data/MediaProfile;

    invoke-direct {v0}, Lcom/sec/ims/volte2/data/MediaProfile;-><init>()V

    .line 464
    .local v0, "mp":Lcom/sec/ims/volte2/data/MediaProfile;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "holdCall "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v4}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3, v0}, Lcom/sec/ims/volte2/IImsCallSession;->hold(Lcom/sec/ims/volte2/data/MediaProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 471
    .end local v0    # "mp":Lcom/sec/ims/volte2/data/MediaProfile;
    goto :goto_0

    .line 466
    :catch_0
    move-exception v0

    .line 467
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hold call failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_2

    .line 469
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionHoldFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 472
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method

.method public inviteParticipants([Ljava/lang/String;)V
    .locals 6
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 616
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const/16 v2, 0x66

    const-string v3, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 617
    const-string v0, "call session was not exists"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 619
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v3, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInviteParticipantsRequestFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 621
    :cond_0
    return-void

    .line 625
    :cond_1
    :try_start_0
    invoke-interface {v0, p1}, Lcom/sec/ims/volte2/IImsCallSession;->extendToConference([Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 631
    goto :goto_0

    .line 626
    :catch_0
    move-exception v0

    .line 627
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "extendToConference failed!! "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v3, :cond_2

    .line 629
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v4, v2, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v3, v4}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInviteParticipantsRequestFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 632
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method

.method public isInCall()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 232
    iget v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mState:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-eqz v0, :cond_0

    .line 233
    sget-object v0, Lcom/google/ims/ImsCallSessionImpl$3;->$SwitchMap$com$sec$internal$ims$volte2$ImsCallSession$STATE:[I

    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->getInternalState()Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession$STATE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 246
    :pswitch_0
    const/4 v0, 0x1

    return v0

    .line 249
    :cond_0
    :goto_0
    const/4 v0, 0x0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public isMultiparty()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 717
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->isConferenceCall()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public merge()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 515
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/16 v1, 0x66

    const/4 v2, 0x0

    const-string v3, "ImsCallSessionImpl"

    if-eqz v0, :cond_8

    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-nez v4, :cond_0

    goto/16 :goto_3

    .line 524
    :cond_0
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v0

    .line 526
    .local v0, "hostId":I
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v4}, Lcom/google/ims/GoogleImsService;->hasConferenceHost()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 527
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v4}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/ims/ImsCallSessionImpl;->getCallIdInt()I

    move-result v0

    .line 530
    :cond_1
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v5}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5, v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getParticipantIdForMerge(II)I

    move-result v4

    .line 532
    .local v4, "participantId":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_3

    .line 533
    const-string/jumbo v5, "there is no participant!"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v3, :cond_2

    .line 535
    new-instance v5, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v5, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v3, v5}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 537
    :cond_2
    return-void

    .line 540
    :cond_3
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v5}, Lcom/google/ims/GoogleImsService;->hasConferenceHost()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 541
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "join to exist conference session "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v1, v2}, Lcom/google/ims/GoogleImsService;->setInitialMerge(Z)V

    .line 543
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v1}, Lcom/google/ims/GoogleImsService;->getConferenceHost()Lcom/google/ims/ImsCallSessionImpl;

    move-result-object v1

    .line 544
    .local v1, "host":Lcom/google/ims/ImsCallSessionImpl;
    invoke-direct {v1, v4}, Lcom/google/ims/ImsCallSessionImpl;->inviteParticipants(I)V

    .line 545
    .end local v1    # "host":Lcom/google/ims/ImsCallSessionImpl;
    goto/16 :goto_2

    .line 546
    :cond_4
    const-string v5, "create new conference session"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v6}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getTtyMode(I)I

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    move v5, v6

    goto :goto_0

    :cond_5
    move v5, v2

    .line 549
    .local v5, "isTtyMode":Z
    :goto_0
    iget-object v7, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v7}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v7

    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-static {v7, v8, v5}, Lcom/google/ims/internal/DataTypeConvertor;->convertToSecCallProfile(ILandroid/telephony/ims/ImsCallProfile;Z)Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v7

    .line 550
    .local v7, "callProfile":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v7, v6}, Lcom/sec/ims/volte2/data/CallProfile;->setConferenceCall(I)V

    .line 551
    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/volte2/data/CallProfile;->getLineMsisdn()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setLineMsisdn(Ljava/lang/String;)V

    .line 552
    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v8}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/volte2/data/CallProfile;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setOriginatingUri(Lcom/sec/ims/util/ImsUri;)V

    .line 554
    const/4 v8, 0x0

    .line 557
    .local v8, "confSession":Lcom/sec/ims/volte2/IImsCallSession;
    :try_start_0
    iget-object v9, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-virtual {v9, v7}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->createSession(Lcom/sec/ims/volte2/data/CallProfile;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v9
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v8, v9

    .line 560
    goto :goto_1

    .line 558
    :catch_0
    move-exception v9

    .line 559
    .local v9, "e":Landroid/os/RemoteException;
    invoke-virtual {v9}, Landroid/os/RemoteException;->printStackTrace()V

    .line 562
    .end local v9    # "e":Landroid/os/RemoteException;
    :goto_1
    if-nez v8, :cond_7

    .line 563
    const-string v6, "Conference Session create failed!!!"

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v3, :cond_6

    .line 566
    new-instance v6, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v6, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v3, v6}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 568
    :cond_6
    return-void

    .line 571
    :cond_7
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v2, "CallRadioTech"

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x12

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    invoke-interface {v8, v1}, Lcom/sec/ims/volte2/IImsCallSession;->setEpdgState(Z)V

    .line 572
    iput-boolean v6, p0, Lcom/google/ims/ImsCallSessionImpl;->mIsConferenceHost:Z

    .line 573
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v1, v6}, Lcom/google/ims/GoogleImsService;->setInitialMerge(Z)V

    .line 574
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v1, p0}, Lcom/google/ims/GoogleImsService;->setConferenceHost(Lcom/google/ims/ImsCallSessionImpl;)V

    .line 576
    new-instance v1, Lcom/google/ims/ImsCallSessionImpl;

    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const/4 v6, 0x0

    iget-object v9, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-direct {v1, v2, v8, v6, v9}, Lcom/google/ims/ImsCallSessionImpl;-><init>(Landroid/telephony/ims/ImsCallProfile;Lcom/sec/ims/volte2/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;Lcom/google/ims/GoogleImsService;)V

    .line 578
    .local v1, "conference":Lcom/google/ims/ImsCallSessionImpl;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Made ConfSession mTransientConfSession = "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " CallId = "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 579
    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 578
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "merge Host : "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " Participant : "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    invoke-interface {v8, v4, v0}, Lcom/sec/ims/volte2/IImsCallSession;->merge(II)V

    .line 583
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    invoke-virtual {v1}, Lcom/google/ims/ImsCallSessionImpl;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeStarted(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsCallProfile;)V

    .line 585
    .end local v1    # "conference":Lcom/google/ims/ImsCallSessionImpl;
    .end local v5    # "isTtyMode":Z
    .end local v7    # "callProfile":Lcom/sec/ims/volte2/data/CallProfile;
    .end local v8    # "confSession":Lcom/sec/ims/volte2/IImsCallSession;
    :goto_2
    return-void

    .line 516
    .end local v0    # "hostId":I
    .end local v4    # "participantId":I
    :cond_8
    :goto_3
    const-string v0, "call session was not exists"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_9

    .line 518
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v3, v1, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionMergeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 520
    :cond_9
    return-void
.end method

.method public reject(I)V
    .locals 5
    .param p1, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 408
    const-string v0, "call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 410
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 412
    :cond_0
    return-void

    .line 416
    :cond_1
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "reject "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " reason "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-direct {p0, p1}, Lcom/google/ims/ImsCallSessionImpl;->convertRejectReasonFromFW(I)I

    move-result v3

    invoke-interface {v0, v3}, Lcom/sec/ims/volte2/IImsCallSession;->reject(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 423
    goto :goto_0

    .line 418
    :catch_0
    move-exception v0

    .line 419
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "reject failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_2

    .line 421
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 424
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method

.method public removeParticipants([Ljava/lang/String;)V
    .locals 9
    .param p1, "participants"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 636
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const-string v1, "ImsCallSessionImpl"

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 637
    const-string v0, "call session was not exists"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 639
    new-instance v1, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v1, v3, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v1}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionRemoveParticipantsRequestFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 641
    :cond_0
    return-void

    .line 645
    :cond_1
    :try_start_0
    array-length v0, p1

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v4, p1, v3

    .line 646
    .local v4, "participant":Ljava/lang/String;
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    invoke-virtual {v5, v4}, Lcom/google/ims/GoogleImsService;->getParticipantId(Ljava/lang/String;)I

    move-result v5

    .line 647
    .local v5, "participantId":I
    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl;->mGoogleImsService:Lcom/google/ims/GoogleImsService;

    const-string v7, "disconnecting"

    const-string v8, "LOCAL"

    invoke-virtual {v6, v5, v7, v8}, Lcom/google/ims/GoogleImsService;->updateParticipant(ILjava/lang/String;Ljava/lang/String;)V

    .line 648
    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v6, v5}, Lcom/sec/ims/volte2/IImsCallSession;->removeParticipants(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 645
    .end local v4    # "participant":Ljava/lang/String;
    .end local v5    # "participantId":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 656
    :cond_2
    nop

    .line 658
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_3

    .line 659
    invoke-interface {v0}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionRemoveParticipantsRequestDelivered()V

    .line 661
    :cond_3
    return-void

    .line 650
    :catch_0
    move-exception v0

    .line 651
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "removeParticipants failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v1, :cond_4

    .line 653
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v2}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v1, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionRemoveParticipantsRequestFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 655
    :cond_4
    return-void
.end method

.method public resume(Landroid/telephony/ims/ImsStreamMediaProfile;)V
    .locals 5
    .param p1, "profile"    # Landroid/telephony/ims/ImsStreamMediaProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 476
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 477
    const-string v0, "call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 479
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionResumeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 481
    :cond_0
    return-void

    .line 485
    :cond_1
    :try_start_0
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->resume()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 491
    goto :goto_0

    .line 486
    :catch_0
    move-exception v0

    .line 487
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "resume call failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_2

    .line 489
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionResumeFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 492
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method

.method public sendDtmf(CLandroid/os/Message;)V
    .locals 4
    .param p1, "c"    # C
    .param p2, "result"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 673
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-nez v0, :cond_0

    .line 674
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "mSession is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    return-void

    .line 678
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/ims/ImsCallSessionImpl;->convertDtmfToCode(C)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/ims/volte2/IImsCallSession;->sendDtmf(IILandroid/os/Message;)V

    .line 680
    if-eqz p2, :cond_1

    iget-object v0, p2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-eqz v0, :cond_1

    .line 681
    iget-object v0, p2, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-virtual {v0, p2}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    .line 683
    :cond_1
    return-void
.end method

.method public sendRttMessage(Ljava/lang/String;)V
    .locals 2
    .param p1, "rttMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1924
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/sec/ims/volte2/IImsCallSession;->sendText(Ljava/lang/String;I)V

    .line 1925
    return-void
.end method

.method public sendRttModifyRequest(Landroid/telephony/ims/ImsCallProfile;)V
    .locals 3
    .param p1, "to"    # Landroid/telephony/ims/ImsCallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1935
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v1

    iget-object v2, p1, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v2}, Landroid/telephony/ims/ImsStreamMediaProfile;->isRttCall()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendRttSessionModifyRequest(IZ)I

    .line 1936
    return-void
.end method

.method public sendRttModifyResponse(Z)V
    .locals 2
    .param p1, "response"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1946
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v0, v0, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v0, p1}, Landroid/telephony/ims/ImsStreamMediaProfile;->setRttMode(I)V

    .line 1947
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendRttSessionModifyResponse(IZ)V

    .line 1948
    return-void
.end method

.method public sendUssd(Ljava/lang/String;)V
    .locals 2
    .param p1, "ussdMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 707
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-nez v0, :cond_0

    .line 708
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "mSession is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    return-void

    .line 712
    :cond_0
    const/4 v1, 0x2

    invoke-interface {v0, v1, p1}, Lcom/sec/ims/volte2/IImsCallSession;->info(ILjava/lang/String;)V

    .line 713
    return-void
.end method

.method public setListener(Landroid/telephony/ims/aidl/IImsCallSessionListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/telephony/ims/aidl/IImsCallSessionListener;

    .line 254
    iput-object p1, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    .line 255
    return-void
.end method

.method public setMute(Z)V
    .locals 0
    .param p1, "muted"    # Z

    .line 263
    return-void
.end method

.method public start(Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .locals 13
    .param p1, "callee"    # Ljava/lang/String;
    .param p2, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 267
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 275
    :cond_0
    const/4 v0, 0x1

    iput v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mState:I

    .line 276
    iput-object p2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 277
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/google/ims/ImsCallSessionImpl;->setCallProfile(I)V

    .line 279
    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v3

    .line 280
    .local v3, "cp":Lcom/sec/ims/volte2/data/CallProfile;
    invoke-virtual {v3, p1}, Lcom/sec/ims/volte2/data/CallProfile;->setDialingNumber(Ljava/lang/String;)V

    .line 282
    invoke-direct {p0}, Lcom/google/ims/ImsCallSessionImpl;->isEmergencyCall()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 283
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v5}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/volte2/data/CallProfile;->getRadioTech()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "CallRadioTech"

    invoke-virtual {v4, v6, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    :cond_1
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v5}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v5

    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v6, v6, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v6}, Landroid/telephony/ims/ImsStreamMediaProfile;->isRttCall()Z

    move-result v6

    invoke-virtual {v4, v5, v6}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->setAutomaticMode(IZ)V

    .line 287
    invoke-virtual {v3}, Lcom/sec/ims/volte2/data/CallProfile;->getMediaProfile()Lcom/sec/ims/volte2/data/MediaProfile;

    move-result-object v4

    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v5, v5, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v5}, Landroid/telephony/ims/ImsStreamMediaProfile;->getRttMode()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/ims/volte2/data/MediaProfile;->setRttMode(I)V

    .line 289
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    const-string v5, "CallPull"

    invoke-virtual {v4, v5}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 290
    iget-object v4, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    iget-object v4, v4, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    const-string v5, "OemCallExtras"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    .line 291
    .local v4, "oemExtras":Landroid/os/Bundle;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "OEM EXTRAS : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    iget-object v5, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v6, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v6}, Lcom/sec/ims/volte2/IImsCallSession;->getPhoneId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getLastDialogEvent(I)Lcom/sec/ims/DialogEvent;

    move-result-object v5

    .line 294
    .local v5, "de":Lcom/sec/ims/DialogEvent;
    const/16 v6, 0x65

    .line 296
    .local v6, "pullFailReason":I
    if-eqz v5, :cond_4

    if-eqz v4, :cond_4

    .line 297
    const-string v7, "android.telephony.ImsExternalCallTracker.extra.EXTERNAL_CALL_ID"

    invoke-virtual {v4, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 299
    .local v7, "dialogId":I
    invoke-virtual {v5}, Lcom/sec/ims/DialogEvent;->getDialogList()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/Dialog;

    .line 300
    .local v9, "pullTarget":Lcom/sec/ims/Dialog;
    if-nez v9, :cond_2

    .line 301
    goto :goto_0

    .line 306
    :cond_2
    :try_start_0
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getDialogId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    .line 310
    .local v10, "targetDialogId":I
    nop

    .line 312
    if-ne v7, v10, :cond_3

    .line 313
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getSipCallId()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_3

    .line 314
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getSipLocalTag()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_3

    .line 315
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getSipRemoteTag()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_3

    .line 316
    iget-object v8, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v11

    invoke-static {v11}, Lcom/google/ims/internal/DataTypeConvertor;->convertToGoogleCallType(I)I

    move-result v11

    iput v11, v8, Landroid/telephony/ims/ImsCallProfile;->mCallType:I

    .line 317
    invoke-virtual {v9}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v8

    invoke-virtual {v3, v8}, Lcom/sec/ims/volte2/data/CallProfile;->setCallType(I)V

    .line 318
    invoke-virtual {v3, v0}, Lcom/sec/ims/volte2/data/CallProfile;->setPullCall(Z)V

    .line 320
    :try_start_1
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-virtual {v5}, Lcom/sec/ims/DialogEvent;->getMsisdn()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8, v9}, Lcom/sec/ims/volte2/IImsCallSession;->pulling(Ljava/lang/String;Lcom/sec/ims/Dialog;)I

    .line 321
    const-string/jumbo v0, "pull call success"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 322
    return-void

    .line 323
    :catch_0
    move-exception v0

    .line 324
    .local v0, "e":Landroid/os/RemoteException;
    const/16 v6, 0x3f7

    .line 325
    goto :goto_1

    .line 328
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v9    # "pullTarget":Lcom/sec/ims/Dialog;
    .end local v10    # "targetDialogId":I
    :cond_3
    goto :goto_0

    .line 307
    .restart local v9    # "pullTarget":Lcom/sec/ims/Dialog;
    :catch_1
    move-exception v10

    .line 308
    .local v10, "e":Ljava/lang/NumberFormatException;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Invalid dialog id "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v2, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    goto :goto_0

    .line 331
    .end local v7    # "dialogId":I
    .end local v9    # "pullTarget":Lcom/sec/ims/Dialog;
    .end local v10    # "e":Ljava/lang/NumberFormatException;
    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_5

    .line 332
    const-string/jumbo v0, "pull call failed"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    invoke-direct {v2, v6, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 335
    .end local v4    # "oemExtras":Landroid/os/Bundle;
    .end local v5    # "de":Lcom/sec/ims/DialogEvent;
    .end local v6    # "pullFailReason":I
    :cond_5
    goto :goto_2

    .line 337
    :cond_6
    :try_start_2
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v0, p1, v3}, Lcom/sec/ims/volte2/IImsCallSession;->start(Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)I

    move-result v0

    if-ltz v0, :cond_7

    .line 345
    goto :goto_2

    .line 338
    :cond_7
    new-instance v0, Landroid/os/RemoteException;

    const-string/jumbo v4, "start return -1"

    invoke-direct {v0, v4}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    .end local v3    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    .end local p0    # "this":Lcom/google/ims/ImsCallSessionImpl;
    .end local p1    # "callee":Ljava/lang/String;
    .end local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    throw v0
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_2

    .line 340
    .restart local v3    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    .restart local p0    # "this":Lcom/google/ims/ImsCallSessionImpl;
    .restart local p1    # "callee":Ljava/lang/String;
    .restart local p2    # "profile":Landroid/telephony/ims/ImsCallProfile;
    :catch_2
    move-exception v0

    .line 341
    .restart local v0    # "e":Landroid/os/RemoteException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "start failed!! "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_8

    .line 343
    new-instance v4, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v5, 0x67

    invoke-direct {v4, v5, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v4}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 347
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_8
    :goto_2
    return-void

    .line 268
    .end local v3    # "cp":Lcom/sec/ims/volte2/data/CallProfile;
    :cond_9
    :goto_3
    const-string v0, "call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_a

    .line 270
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 272
    :cond_a
    return-void
.end method

.method public startConference([Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .locals 5
    .param p1, "participants"    # [Ljava/lang/String;
    .param p2, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 352
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 353
    const-string/jumbo v0, "startConference call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 355
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 357
    :cond_0
    return-void

    .line 361
    :cond_1
    const/4 v0, 0x1

    :try_start_0
    iput v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mState:I

    .line 362
    iput-object p2, p0, Lcom/google/ims/ImsCallSessionImpl;->mCallProfile:Landroid/telephony/ims/ImsCallProfile;

    .line 363
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/google/ims/ImsCallSessionImpl;->setCallProfile(I)V

    .line 364
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v3

    invoke-interface {v0, p1, v3}, Lcom/sec/ims/volte2/IImsCallSession;->startConference([Ljava/lang/String;Lcom/sec/ims/volte2/data/CallProfile;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 370
    goto :goto_0

    .line 365
    :catch_0
    move-exception v0

    .line 366
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "startConference failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_2

    .line 368
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionInitiatedFailed(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 371
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_2
    :goto_0
    return-void
.end method

.method public startDtmf(C)V
    .locals 2
    .param p1, "c"    # C
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 687
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-nez v0, :cond_0

    .line 688
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "mSession is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    return-void

    .line 692
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/ims/ImsCallSessionImpl;->convertDtmfToCode(C)I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/ims/volte2/IImsCallSession;->startDtmf(I)V

    .line 693
    return-void
.end method

.method public stopDtmf()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 697
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    if-nez v0, :cond_0

    .line 698
    const-string v0, "ImsCallSessionImpl"

    const-string v1, "mSession is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    return-void

    .line 702
    :cond_0
    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->stopDtmf()V

    .line 703
    return-void
.end method

.method public terminate(I)V
    .locals 5
    .param p1, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 428
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v1, 0x0

    const-string v2, "ImsCallSessionImpl"

    if-nez v0, :cond_1

    .line 429
    const-string v0, "call session was not exists"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v0, :cond_0

    .line 431
    new-instance v2, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v3, 0x66

    invoke-direct {v2, v3, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v0, v2}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 433
    :cond_0
    return-void

    .line 437
    :cond_1
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "terminate "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v3}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v0}, Lcom/sec/ims/volte2/IImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/volte2/data/CallProfile;->getCallType()I

    move-result v0

    const/16 v3, 0xc

    if-ne v0, v3, :cond_2

    .line 439
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    const/4 v3, 0x3

    const-string v4, "1"

    invoke-interface {v0, v3, v4}, Lcom/sec/ims/volte2/IImsCallSession;->info(ILjava/lang/String;)V

    goto :goto_0

    .line 441
    :cond_2
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-direct {p0, p1}, Lcom/google/ims/ImsCallSessionImpl;->convertEndReasonFromFW(I)I

    move-result v3

    invoke-interface {v0, v3}, Lcom/sec/ims/volte2/IImsCallSession;->terminate(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 448
    :goto_0
    goto :goto_1

    .line 443
    :catch_0
    move-exception v0

    .line 444
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "terminate failed!! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    iget-object v2, p0, Lcom/google/ims/ImsCallSessionImpl;->mListener:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    if-eqz v2, :cond_3

    .line 446
    new-instance v3, Landroid/telephony/ims/ImsReasonInfo;

    const/16 v4, 0x67

    invoke-direct {v3, v4, v1}, Landroid/telephony/ims/ImsReasonInfo;-><init>(II)V

    invoke-interface {v2, v3}, Landroid/telephony/ims/aidl/IImsCallSessionListener;->callSessionTerminated(Landroid/telephony/ims/ImsReasonInfo;)V

    .line 449
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_3
    :goto_1
    return-void
.end method

.method public transferCall(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "targetNumber"    # Ljava/lang/String;
    .param p2, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1957
    iget-object v0, p0, Lcom/google/ims/ImsCallSessionImpl;->mVolteServiceModule:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, p0, Lcom/google/ims/ImsCallSessionImpl;->mSession:Lcom/sec/ims/volte2/IImsCallSession;

    invoke-interface {v1}, Lcom/sec/ims/volte2/IImsCallSession;->getCallId()I

    move-result v1

    invoke-virtual {v0, v1, p1, p2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->pushCall(ILjava/lang/String;Ljava/lang/String;)V

    .line 1958
    return-void
.end method

.method public update(ILandroid/telephony/ims/ImsStreamMediaProfile;)V
    .locals 0
    .param p1, "callType"    # I
    .param p2, "profile"    # Landroid/telephony/ims/ImsStreamMediaProfile;

    .line 590
    return-void
.end method
