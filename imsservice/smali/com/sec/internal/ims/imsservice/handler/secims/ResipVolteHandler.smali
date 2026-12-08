.class public Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;
.super Lcom/sec/internal/ims/imsservice/handler/VolteHandler;
.source "ResipVolteHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeServiceXmlParser;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdXmlParser;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;,
        Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    }
.end annotation


# static fields
.field private static final ADD_CONF_PARTICIPANT:I = 0x0

.field private static final ALTERNATIVE_SERVICE:Ljava/lang/String; = "application/3gpp-ims+xml"

.field private static final DIALOG_EVENT_MIME_TYPE:Ljava/lang/String; = "application/dialog-info+xml"

.field private static final EVENT_CALL_STATE_CHANGE:I = 0x64

.field private static final EVENT_CDPN_INFO:I = 0x6b

.field private static final EVENT_CONFERENCE_UPDATE:I = 0x66

.field private static final EVENT_DEDICATED_BEARER_EVENT:I = 0x6e

.field private static final EVENT_DELAYED_CALL_STATE_CHANGE:I = 0xc8

.field private static final EVENT_DIALOG_EVENT_RECEIVED:I = 0x69

.field private static final EVENT_DIALOG_SUBSCRIBE_STATUS_RECEIVED:I = 0x6d

.field private static final EVENT_DTMF_INFO:I = 0x70

.field private static final EVENT_END_CALL_RESPONSE:I = 0x2

.field private static final EVENT_HOLD_CALL_RESPONSE:I = 0x4

.field private static final EVENT_INFO_CALL_RESPONSE:I = 0x7

.field private static final EVENT_MAKE_CALL_RESPONSE:I = 0x1

.field private static final EVENT_MERGE_CALL_RESPONSE:I = 0x3

.field private static final EVENT_MODIFY_CALL:I = 0x6a

.field private static final EVENT_NEW_INCOMING_CALL:I = 0x65

.field private static final EVENT_PULLING_CALL_RESPONSE:I = 0x6

.field private static final EVENT_REFER_RECEIVED:I = 0x67

.field private static final EVENT_REFER_STATUS:I = 0x68

.field private static final EVENT_RESUME_CALL_RESPONSE:I = 0x5

.field private static final EVENT_RRC_CONNECTION:I = 0x6f

.field private static final EVENT_RTP_LOSS_RATE_NOTI:I = 0x6c

.field private static final EVENT_SIPMSG_INFO:I = 0x72

.field private static final EVENT_TEXT_INFO:I = 0x71

.field private static final EVENT_UPDATE_AUDIO_INTEFACE_RESPONSE:I = 0x8

.field private static final LOG_TAG:Ljava/lang/String; = "ResipVolteHandler"

.field private static final MO_TIMEOUT_MILLIS:I = 0x7530

.field private static final REMOVE_CONF_PARTICIPANT:I = 0x1

.field private static final URN_SOS:Ljava/lang/String; = "urn:service:sos"

.field private static final URN_SOS_AMBULANCE:Ljava/lang/String; = "urn:service:sos.ambulance"

.field private static final URN_SOS_FIRE:Ljava/lang/String; = "urn:service:sos.fire"

.field private static final URN_SOS_MARINE:Ljava/lang/String; = "urn:service:sos.marine"

.field private static final URN_SOS_MOUNTAIN:Ljava/lang/String; = "urn:service:sos.mountain"

.field private static final URN_SOS_POLICE:Ljava/lang/String; = "urn:service:sos.police"

.field private static final USSD_INDI_BY_MESSAGE_MIME_TYPE:Ljava/lang/String; = "application/ussd"

.field private static final USSD_MIME_TYPE:Ljava/lang/String; = "application/vnd.3gpp.ussd+xml"

.field private static final mMainSosSubserviceSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mAudioInterfaceHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;

.field private mAudioInterfaceThread:Landroid/os/HandlerThread;

.field protected mAutomaticMode:[Z

.field private final mCallList:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;",
            ">;"
        }
    .end annotation
.end field

.field private final mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mContext:Landroid/content/Context;

.field private final mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mDtmfEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mIncomingCallEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private final mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field protected mRttMode:[I

.field private final mSIPMSGNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field private mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

.field private mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private final mTextEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field protected mTtyMode:[I

.field private final mUssdEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 192
    new-instance v0, Ljava/util/HashSet;

    const-string/jumbo v1, "urn:service:sos"

    const-string/jumbo v2, "urn:service:sos.ambulance"

    const-string/jumbo v3, "urn:service:sos.fire"

    const-string/jumbo v4, "urn:service:sos.marine"

    const-string/jumbo v5, "urn:service:sos.mountain"

    const-string/jumbo v6, "urn:service:sos.police"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mMainSosSubserviceSet:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;

    .line 351
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/VolteHandler;-><init>(Landroid/os/Looper;)V

    .line 143
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 144
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mIncomingCallEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 145
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mUssdEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 146
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 147
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 148
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 149
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 150
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 151
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDtmfEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 152
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTextEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 153
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 154
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 155
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mSIPMSGNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 191
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    .line 203
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAudioInterfaceThread:Landroid/os/HandlerThread;

    .line 204
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAudioInterfaceHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;

    .line 353
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mContext:Landroid/content/Context;

    .line 354
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 355
    return-void
.end method

.method private IsModifiableNeedToBeIgnored(Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;Lcom/sec/internal/ims/util/Mno;)Z
    .locals 7
    .param p1, "state"    # Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .param p2, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 2837
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v0

    .line 2838
    const/4 v1, 0x0

    .line 2839
    .local v1, "mdecCallCnt":I
    const/4 v2, 0x0

    move v3, v2

    .local v3, "i":I
    :goto_0
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 2840
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 2841
    .local v4, "key":I
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 2842
    .local v5, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v5, :cond_0

    iget-object v6, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->getUaProfile()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 2843
    iget-object v6, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->getUaProfile()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getMdecType()I

    move-result v6

    if-lez v6, :cond_0

    .line 2844
    add-int/lit8 v1, v1, 0x1

    .line 2839
    .end local v4    # "key":I
    .end local v5    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2849
    .end local v3    # "i":I
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_LOCAL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v4, 0x1

    if-eq p1, v3, :cond_2

    sget-object v3, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_REMOTE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    if-eq p1, v3, :cond_2

    sget-object v3, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_BOTH:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    if-eq p1, v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    .line 2850
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    sub-int/2addr v3, v1

    if-le v3, v4, :cond_3

    .line 2851
    :cond_2
    invoke-virtual {p2}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p2}, Lcom/sec/internal/ims/util/Mno;->isHkMo()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {p2}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 2854
    .end local v1    # "mdecCallCnt":I
    :cond_3
    monitor-exit v0

    .line 2855
    return v2

    .line 2852
    .restart local v1    # "mdecCallCnt":I
    :cond_4
    :goto_1
    monitor-exit v0

    return v4

    .line 2854
    .end local v1    # "mdecCallCnt":I
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 126
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onUpdateAudioInterfaceResponse(Lcom/sec/internal/ims/util/AsyncResult;)V

    return-void
.end method

.method private addCall(ILcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)V
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "call"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 2781
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v0

    .line 2782
    :try_start_0
    const-string v1, "ResipVolteHandler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Add Call "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2783
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 2784
    monitor-exit v0

    .line 2785
    return-void

    .line 2784
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private answerCall(IILjava/lang/String;)I
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "callType"    # I
    .param p3, "cmcCallTime"    # Ljava/lang/String;

    .line 805
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "answerCallWithCallType: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " callType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " cmcCallEstablishTime "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 809
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    const/4 v2, -0x1

    if-nez v0, :cond_0

    .line 810
    const-string v3, "answerCallWithCallType: session not found."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->dumpCall()V

    .line 812
    return v2

    .line 815
    :cond_0
    if-ne p2, v2, :cond_1

    .line 816
    iget p2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 819
    :cond_1
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/UserAgent;->answerCall(IILjava/lang/String;)V

    .line 820
    const/4 v1, 0x0

    return v1
.end method

.method private convertDedicatedBearerState(I)I
    .locals 1
    .param p1, "state"    # I

    .line 2360
    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 2368
    const/4 v0, 0x0

    return v0

    .line 2366
    :cond_0
    return v0

    .line 2364
    :cond_1
    return v0

    .line 2362
    :cond_2
    return v0
.end method

.method private convertToCallTypeBackward(I)I
    .locals 3
    .param p1, "callType"    # I

    .line 2741
    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    .line 2775
    :pswitch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "convertToCallType: unknown call type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ResipVolteHandler"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2776
    return v0

    .line 2773
    :pswitch_1
    const/16 v0, 0x13

    return v0

    .line 2771
    :pswitch_2
    const/16 v0, 0x12

    return v0

    .line 2767
    :pswitch_3
    const/16 v0, 0xf

    return v0

    .line 2765
    :pswitch_4
    const/16 v0, 0xe

    return v0

    .line 2769
    :pswitch_5
    const/16 v0, 0xc

    return v0

    .line 2763
    :pswitch_6
    const/16 v0, 0xb

    return v0

    .line 2761
    :pswitch_7
    const/16 v0, 0xa

    return v0

    .line 2759
    :pswitch_8
    const/16 v0, 0x9

    return v0

    .line 2757
    :pswitch_9
    const/16 v0, 0x8

    return v0

    .line 2755
    :pswitch_a
    const/4 v0, 0x7

    return v0

    .line 2753
    :pswitch_b
    const/4 v0, 0x6

    return v0

    .line 2751
    :pswitch_c
    const/4 v0, 0x5

    return v0

    .line 2749
    :pswitch_d
    const/4 v0, 0x4

    return v0

    .line 2747
    :pswitch_e
    const/4 v0, 0x3

    return v0

    .line 2745
    :pswitch_f
    const/4 v0, 0x2

    return v0

    .line 2743
    :pswitch_10
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private convertToCallTypeForward(I)I
    .locals 3
    .param p1, "callType"    # I

    .line 2699
    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    .line 2735
    :pswitch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "convertToCallType:: unknown call type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ResipVolteHandler"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2736
    return v0

    .line 2733
    :pswitch_1
    const/16 v0, 0x13

    return v0

    .line 2731
    :pswitch_2
    const/16 v0, 0x12

    return v0

    .line 2729
    :pswitch_3
    const/16 v0, 0xf

    return v0

    .line 2727
    :pswitch_4
    const/16 v0, 0xe

    return v0

    .line 2725
    :pswitch_5
    return v0

    .line 2723
    :pswitch_6
    const/16 v0, 0xc

    return v0

    .line 2721
    :pswitch_7
    const/16 v0, 0xb

    return v0

    .line 2719
    :pswitch_8
    const/16 v0, 0xa

    return v0

    .line 2717
    :pswitch_9
    const/16 v0, 0x9

    return v0

    .line 2715
    :pswitch_a
    const/16 v0, 0x8

    return v0

    .line 2713
    :pswitch_b
    const/4 v0, 0x7

    return v0

    .line 2711
    :pswitch_c
    const/4 v0, 0x6

    return v0

    .line 2709
    :pswitch_d
    const/4 v0, 0x5

    return v0

    .line 2707
    :pswitch_e
    const/4 v0, 0x4

    return v0

    .line 2705
    :pswitch_f
    const/4 v0, 0x3

    return v0

    .line 2703
    :pswitch_10
    const/4 v0, 0x2

    return v0

    .line 2701
    :pswitch_11
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private convertToVolteState(II)Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .locals 2
    .param p1, "state"    # I
    .param p2, "statusCode"    # I

    .line 2654
    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    const/4 v0, 0x2

    if-eq p1, v0, :cond_5

    const/4 v0, 0x4

    if-eq p1, v0, :cond_4

    const/4 v0, 0x5

    if-eq p1, v0, :cond_3

    const/16 v0, 0x12

    if-eq p1, v0, :cond_2

    packed-switch p1, :pswitch_data_0

    .line 2693
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convertToVolteState: unknown Call state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2694
    const/4 v0, 0x0

    return-object v0

    .line 2670
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->REFRESHFAIL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2687
    :pswitch_1
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->SESSIONPROGRESS:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2680
    :pswitch_2
    if-eqz p2, :cond_0

    const/16 v0, 0x462

    if-eq p2, v0, :cond_0

    .line 2682
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ERROR:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2684
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->MODIFIED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2666
    :pswitch_3
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_BOTH:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2678
    :pswitch_4
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->EARLY_MEDIA_START:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2672
    :pswitch_5
    if-eqz p2, :cond_1

    .line 2673
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ERROR:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2675
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ENDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2664
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_REMOTE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2662
    :pswitch_7
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_LOCAL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2668
    :pswitch_8
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ESTABLISHED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2691
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->EXTEND_TO_CONFERENCE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2689
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->FORWARDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2660
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->RINGING_BACK:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2656
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CALLING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    .line 2658
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->TRYING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private createUssdContents(ILjava/lang/String;I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    .locals 10
    .param p1, "phoneId"    # I
    .param p2, "dialString"    # Ljava/lang/String;
    .param p3, "type"    # I

    .line 550
    const-string v0, "error-code"

    const-string/jumbo v1, "ussd-string"

    const-string v2, "language"

    const-string/jumbo v3, "ussd-data"

    const-string v4, "ResipVolteHandler"

    const-string v5, ""

    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v6

    .line 551
    .local v6, "xmlSerializer":Lorg/xmlpull/v1/XmlSerializer;
    new-instance v7, Ljava/io/StringWriter;

    invoke-direct {v7}, Ljava/io/StringWriter;-><init>()V

    .line 554
    .local v7, "xmlStringWriter":Ljava/io/StringWriter;
    :try_start_0
    invoke-interface {v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/Writer;)V

    .line 555
    const-string v8, "UTF-8"

    const/4 v9, 0x0

    invoke-interface {v6, v8, v9}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 556
    const-string v8, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v9, 0x1

    invoke-interface {v6, v8, v9}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 557
    invoke-interface {v6, v5, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 559
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    .line 560
    .local v8, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->SMART_CAMBODIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v8, v9, :cond_3

    .line 561
    invoke-interface {v6, v5, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 562
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->HK3:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_0

    .line 563
    const-string/jumbo v9, "un"

    invoke-interface {v6, v9}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_1

    .line 564
    :cond_0
    sget-object v9, Lcom/sec/internal/ims/util/Mno;->H3G_AT:Lcom/sec/internal/ims/util/Mno;

    if-eq v8, v9, :cond_2

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->TIGO_BOLIVIA:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_1

    goto :goto_0

    .line 567
    :cond_1
    const-string v9, "en"

    invoke-interface {v6, v9}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_1

    .line 565
    :cond_2
    :goto_0
    const-string/jumbo v9, "undefined"

    invoke-interface {v6, v9}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 569
    :goto_1
    invoke-interface {v6, v5, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 572
    :cond_3
    const/4 v2, 0x3

    if-ne p3, v2, :cond_4

    .line 573
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createUssdContents: error - \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    invoke-interface {v6, v5, v0}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 575
    invoke-interface {v6, p2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 576
    invoke-interface {v6, v5, v0}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_2

    .line 578
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createUssdContents: dialstring - \n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    invoke-interface {v6, v5, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 580
    invoke-interface {v6, p2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 581
    invoke-interface {v6, v5, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 584
    :goto_2
    invoke-interface {v6, v5, v3}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 586
    invoke-interface {v6}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 589
    .end local v8    # "mno":Lcom/sec/internal/ims/util/Mno;
    goto :goto_3

    .line 587
    :catch_0
    move-exception v0

    .line 588
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "Failed to createUssdContents()"

    invoke-static {v4, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 591
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3
    new-instance v0, Lcom/google/flatbuffers/FlatBufferBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;-><init>(I)V

    .line 592
    .local v0, "builder":Lcom/google/flatbuffers/FlatBufferBuilder;
    const-string v1, "application/vnd.3gpp.ussd+xml"

    invoke-virtual {v0, v1}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v1

    .line 593
    .local v1, "mimeOffset":I
    invoke-virtual {v7}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/google/flatbuffers/FlatBufferBuilder;->createString(Ljava/lang/CharSequence;)I

    move-result v2

    .line 594
    .local v2, "xmlStringOffset":I
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->startAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)V

    .line 595
    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addMimeType(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 596
    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->addContents(Lcom/google/flatbuffers/FlatBufferBuilder;I)V

    .line 597
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->endAdditionalContents(Lcom/google/flatbuffers/FlatBufferBuilder;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/google/flatbuffers/FlatBufferBuilder;->finish(I)V

    .line 599
    invoke-virtual {v0}, Lcom/google/flatbuffers/FlatBufferBuilder;->dataBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->getRootAsAdditionalContents(Ljava/nio/ByteBuffer;)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v3

    .line 601
    .local v3, "ret":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "createUssdContents: built contents - \n"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    return-object v3
.end method

.method private dumpCall()V
    .locals 7

    .line 2823
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v0

    .line 2824
    :try_start_0
    const-string v1, "ResipVolteHandler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Call List Size : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2825
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2826
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 2827
    .local v2, "key":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 2829
    .local v3, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v3, :cond_0

    .line 2830
    const-string v4, "ResipVolteHandler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Session Id : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " in the list"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2825
    .end local v2    # "key":I
    .end local v3    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2833
    .end local v1    # "i":I
    :cond_1
    monitor-exit v0

    .line 2834
    return-void

    .line 2833
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private getCall(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .locals 5
    .param p1, "callType"    # I

    .line 2809
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v0

    .line 2810
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2811
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 2812
    .local v2, "key":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 2814
    .local v3, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v3, :cond_0

    iget v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    if-ne v4, p1, :cond_0

    .line 2815
    monitor-exit v0

    return-object v3

    .line 2810
    .end local v2    # "key":I
    .end local v3    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2818
    .end local v1    # "i":I
    :cond_1
    monitor-exit v0

    .line 2819
    const/4 v0, 0x0

    return-object v0

    .line 2818
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .locals 5
    .param p1, "sessionId"    # I

    .line 2795
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v0

    .line 2796
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 2797
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 2798
    .local v2, "key":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 2800
    .local v3, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v3, :cond_0

    iget v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    if-ne v4, p1, :cond_0

    .line 2801
    monitor-exit v0

    return-object v3

    .line 2796
    .end local v2    # "key":I
    .end local v3    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2804
    .end local v1    # "i":I
    :cond_1
    monitor-exit v0

    .line 2805
    const/4 v0, 0x0

    return-object v0

    .line 2804
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private getEmergencyUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2
    .param p1, "phoneId"    # I

    .line 1537
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 1538
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1540
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    const/16 v1, 0xf

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentOnPdn(II)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private getIsDnsQueryInprogress(I)Z
    .locals 2
    .param p1, "phoneId"    # I

    .line 1550
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 1551
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1552
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getIsDnsQueryInprogress(I)Z

    move-result v1

    return v1
.end method

.method private getLocalVideoCapa(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)Z
    .locals 2
    .param p1, "call"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 1671
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1672
    return v0

    .line 1674
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 1675
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    if-nez v1, :cond_1

    .line 1676
    return v0

    .line 1679
    :cond_1
    const-string v0, "mmtel-video"

    invoke-virtual {v1, v0}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private getParticipantStatus(I)I
    .locals 1
    .param p1, "status"    # I

    .line 2407
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 2408
    return v0

    .line 2409
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 2410
    return v0

    .line 2411
    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 2413
    return v0

    .line 2414
    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 2416
    return v0

    .line 2417
    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    .line 2419
    return v0

    .line 2420
    :cond_4
    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    .line 2421
    return v0

    .line 2423
    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method private getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2
    .param p1, "handle"    # I

    .line 1544
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 1545
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1546
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgent(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private getUa(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "service"    # Ljava/lang/String;

    .line 1505
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(ILjava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    return-object v0
.end method

.method private getUa(ILjava/lang/String;I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "service"    # Ljava/lang/String;
    .param p3, "mdecType"    # I

    .line 1510
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1513
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByPhoneId(ILjava/lang/String;)[Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 1514
    .local v1, "uaList":[Lcom/sec/internal/ims/imsservice/UserAgent;
    array-length v2, v1

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 1515
    return-object v3

    .line 1518
    :cond_0
    array-length v2, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v1, v4

    .line 1519
    .local v5, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v5, :cond_1

    .line 1520
    goto :goto_1

    .line 1523
    :cond_1
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v6

    if-ne v6, p3, :cond_2

    .line 1524
    return-object v5

    .line 1518
    .end local v5    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1527
    :cond_3
    return-object v3
.end method

.method private getUaByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;
    .locals 2
    .param p1, "regId"    # I

    .line 1531
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 1532
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;

    .line 1533
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/ResipRegistrationManager;->getUserAgentByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    return-object v1
.end method

.method private notifyCallStatus(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;I)V
    .locals 36
    .param p1, "call"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .param p2, "state"    # Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .param p3, "cs"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
    .param p4, "delay"    # I

    .line 1683
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    move/from16 v3, p4

    if-eqz p3, :cond_0

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v5

    invoke-direct {v1, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeBackward(I)I

    move-result v5

    goto :goto_0

    .line 1684
    :cond_0
    const/4 v5, 0x1

    :goto_0
    nop

    .line 1685
    .local v5, "callType":I
    if-eqz p3, :cond_1

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v7

    long-to-int v7, v7

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    .line 1686
    .local v7, "statusCode":I
    :goto_1
    const-string v8, ""

    if-eqz p3, :cond_2

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->reasonPhrase()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    move-object v9, v8

    .line 1687
    .local v9, "reasonPhrase":Ljava/lang/String;
    :goto_2
    if-eqz p3, :cond_3

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteVideoCapa()Z

    move-result v10

    if-eqz v10, :cond_3

    const/4 v10, 0x1

    goto :goto_3

    :cond_3
    const/4 v10, 0x0

    .line 1688
    .local v10, "remoteVideoCapa":Z
    :goto_3
    if-eqz p3, :cond_4

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->width()J

    move-result-wide v11

    long-to-int v11, v11

    goto :goto_4

    :cond_4
    const/16 v11, 0x1e0

    .line 1689
    .local v11, "width":I
    :goto_4
    if-eqz p3, :cond_5

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->height()J

    move-result-wide v12

    long-to-int v12, v12

    goto :goto_5

    :cond_5
    const/16 v12, 0x280

    .line 1690
    .local v12, "height":I
    :goto_5
    if-eqz p3, :cond_6

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->conferenceSupport()Ljava/lang/String;

    move-result-object v14

    goto :goto_6

    :cond_6
    const/4 v14, 0x0

    .line 1691
    .local v14, "conferenceSupport":Ljava/lang/String;
    :goto_6
    if-eqz p3, :cond_7

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->isFocus()Z

    move-result v15

    if-eqz v15, :cond_7

    const/4 v15, 0x1

    goto :goto_7

    :cond_7
    const/4 v15, 0x0

    .line 1692
    .local v15, "isFocus":Z
    :goto_7
    if-eqz v10, :cond_8

    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getLocalVideoCapa(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)Z

    move-result v16

    if-eqz v16, :cond_8

    const/16 v16, 0x1

    goto :goto_8

    :cond_8
    const/16 v16, 0x0

    .line 1693
    .local v16, "modifiable":Z
    :goto_8
    if-eqz p3, :cond_9

    move-object/from16 v18, v14

    .end local v14    # "conferenceSupport":Ljava/lang/String;
    .local v18, "conferenceSupport":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->localVideoRtpPort()J

    move-result-wide v13

    long-to-int v13, v13

    goto :goto_9

    .end local v18    # "conferenceSupport":Ljava/lang/String;
    .restart local v14    # "conferenceSupport":Ljava/lang/String;
    :cond_9
    move-object/from16 v18, v14

    .end local v14    # "conferenceSupport":Ljava/lang/String;
    .restart local v18    # "conferenceSupport":Ljava/lang/String;
    const/4 v13, 0x0

    .line 1694
    .local v13, "localVideoRtpPort":I
    :goto_9
    if-eqz p3, :cond_a

    move/from16 v19, v7

    .end local v7    # "statusCode":I
    .local v19, "statusCode":I
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->localVideoRtcpPort()J

    move-result-wide v6

    long-to-int v6, v6

    goto :goto_a

    .end local v19    # "statusCode":I
    .restart local v7    # "statusCode":I
    :cond_a
    move/from16 v19, v7

    .end local v7    # "statusCode":I
    .restart local v19    # "statusCode":I
    const/4 v6, 0x0

    .line 1695
    .local v6, "localVideoRtcpPort":I
    :goto_a
    if-eqz p3, :cond_b

    move v7, v15

    .end local v15    # "isFocus":Z
    .local v7, "isFocus":Z
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteVideoRtpPort()J

    move-result-wide v14

    long-to-int v14, v14

    goto :goto_b

    .end local v7    # "isFocus":Z
    .restart local v15    # "isFocus":Z
    :cond_b
    move v7, v15

    .end local v15    # "isFocus":Z
    .restart local v7    # "isFocus":Z
    const/4 v14, 0x0

    .line 1696
    .local v14, "remoteVideoRtpPort":I
    :goto_b
    if-eqz p3, :cond_c

    move/from16 v21, v5

    .end local v5    # "callType":I
    .local v21, "callType":I
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteVideoRtcpPort()J

    move-result-wide v4

    long-to-int v4, v4

    goto :goto_c

    .end local v21    # "callType":I
    .restart local v5    # "callType":I
    :cond_c
    move/from16 v21, v5

    .end local v5    # "callType":I
    .restart local v21    # "callType":I
    const/4 v4, 0x0

    .line 1697
    .local v4, "remoteVideoRtcpPort":I
    :goto_c
    if-eqz p3, :cond_d

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->serviceUrn()Ljava/lang/String;

    move-result-object v5

    goto :goto_d

    :cond_d
    const/4 v5, 0x0

    .line 1698
    .local v5, "serviceUrn":Ljava/lang/String;
    :goto_d
    if-eqz p3, :cond_e

    move/from16 v22, v4

    .end local v4    # "remoteVideoRtcpPort":I
    .local v22, "remoteVideoRtcpPort":I
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->retryAfter()J

    move-result-wide v3

    long-to-int v3, v3

    goto :goto_e

    .end local v22    # "remoteVideoRtcpPort":I
    .restart local v4    # "remoteVideoRtcpPort":I
    :cond_e
    move/from16 v22, v4

    .end local v4    # "remoteVideoRtcpPort":I
    .restart local v22    # "remoteVideoRtcpPort":I
    const/4 v3, 0x0

    .line 1699
    .local v3, "retryAfter":I
    :goto_e
    if-eqz p3, :cond_10

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->localHoldTone()Z

    move-result v4

    if-eqz v4, :cond_f

    goto :goto_f

    :cond_f
    const/4 v4, 0x0

    goto :goto_10

    :cond_10
    :goto_f
    const/4 v4, 0x1

    .line 1700
    .local v4, "localHoldTone":Z
    :goto_10
    if-eqz p3, :cond_11

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->historyInfo()Ljava/lang/String;

    move-result-object v23

    goto :goto_11

    :cond_11
    move-object/from16 v23, v8

    :goto_11
    move-object/from16 v24, v23

    .line 1701
    .local v24, "historyInfo":Ljava/lang/String;
    if-eqz p3, :cond_13

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->cvoEnabled()Z

    move-result v23

    if-eqz v23, :cond_12

    goto :goto_12

    :cond_12
    const/16 v23, 0x0

    goto :goto_13

    :cond_13
    :goto_12
    const/16 v23, 0x1

    :goto_13
    move/from16 v25, v23

    .line 1702
    .local v25, "cvoEnabled":Z
    if-eqz p3, :cond_14

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->alertInfo()Ljava/lang/String;

    move-result-object v23

    goto :goto_14

    :cond_14
    const/16 v23, 0x0

    :goto_14
    move-object/from16 v26, v23

    .line 1703
    .local v26, "alertInfo":Ljava/lang/String;
    if-eqz p3, :cond_15

    move/from16 v23, v3

    move/from16 v27, v4

    .end local v3    # "retryAfter":I
    .end local v4    # "localHoldTone":Z
    .local v23, "retryAfter":I
    .local v27, "localHoldTone":Z
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->videoCrbtType()J

    move-result-wide v3

    long-to-int v3, v3

    goto :goto_15

    .end local v23    # "retryAfter":I
    .end local v27    # "localHoldTone":Z
    .restart local v3    # "retryAfter":I
    .restart local v4    # "localHoldTone":Z
    :cond_15
    move/from16 v23, v3

    move/from16 v27, v4

    .end local v3    # "retryAfter":I
    .end local v4    # "localHoldTone":Z
    .restart local v23    # "retryAfter":I
    .restart local v27    # "localHoldTone":Z
    const/4 v3, 0x0

    .line 1704
    .local v3, "videoCrbtType":I
    :goto_15
    if-eqz p3, :cond_16

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->cmcDeviceId()Ljava/lang/String;

    move-result-object v4

    goto :goto_16

    :cond_16
    move-object v4, v8

    .line 1705
    .local v4, "cmcDeviceId":Ljava/lang/String;
    :goto_16
    if-eqz p3, :cond_17

    move/from16 v28, v3

    move-object/from16 v29, v4

    .end local v3    # "videoCrbtType":I
    .end local v4    # "cmcDeviceId":Ljava/lang/String;
    .local v28, "videoCrbtType":I
    .local v29, "cmcDeviceId":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->audioRxTrackId()J

    move-result-wide v3

    long-to-int v3, v3

    goto :goto_17

    .end local v28    # "videoCrbtType":I
    .end local v29    # "cmcDeviceId":Ljava/lang/String;
    .restart local v3    # "videoCrbtType":I
    .restart local v4    # "cmcDeviceId":Ljava/lang/String;
    :cond_17
    move/from16 v28, v3

    move-object/from16 v29, v4

    .end local v3    # "videoCrbtType":I
    .end local v4    # "cmcDeviceId":Ljava/lang/String;
    .restart local v28    # "videoCrbtType":I
    .restart local v29    # "cmcDeviceId":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1706
    .local v3, "audioRxTrackId":I
    :goto_17
    if-eqz p3, :cond_18

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->cmcCallTime()Ljava/lang/String;

    move-result-object v8

    :cond_18
    move-object v4, v8

    .line 1707
    .local v4, "cmcCallTime":Ljava/lang/String;
    if-eqz p3, :cond_19

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->featureCaps()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v17, v8

    goto :goto_18

    :cond_19
    const/16 v17, 0x0

    :goto_18
    move-object/from16 v8, v17

    .line 1708
    .local v8, "featureCaps":Ljava/lang/String;
    if-eqz p3, :cond_1a

    move/from16 v17, v3

    move-object/from16 v30, v4

    .end local v3    # "audioRxTrackId":I
    .end local v4    # "cmcCallTime":Ljava/lang/String;
    .local v17, "audioRxTrackId":I
    .local v30, "cmcCallTime":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->audioEarlyMediaDir()J

    move-result-wide v3

    long-to-int v3, v3

    goto :goto_19

    .end local v17    # "audioRxTrackId":I
    .end local v30    # "cmcCallTime":Ljava/lang/String;
    .restart local v3    # "audioRxTrackId":I
    .restart local v4    # "cmcCallTime":Ljava/lang/String;
    :cond_1a
    move/from16 v17, v3

    move-object/from16 v30, v4

    .end local v3    # "audioRxTrackId":I
    .end local v4    # "cmcCallTime":Ljava/lang/String;
    .restart local v17    # "audioRxTrackId":I
    .restart local v30    # "cmcCallTime":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1709
    .local v3, "audioEarlyMediaDir":I
    :goto_19
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v4

    .line 1710
    .local v4, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->get()Ljava/lang/String;

    move-result-object v31

    .line 1712
    .local v31, "salesCode":Ljava/lang/String;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyCallStatus() session: "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", callstate: "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", callType: "

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v21

    .end local v21    # "callType":I
    .local v1, "callType":I
    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", statusCode: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v0, v19

    .end local v19    # "statusCode":I
    .local v0, "statusCode":I
    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .end local v0    # "statusCode":I
    .restart local v19    # "statusCode":I
    const-string v0, ", reasonPhrase: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", remoteVideoCapa: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", localVideoCapa: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1716
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getLocalVideoCapa(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)Z

    move-result v0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", width: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", height: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isFocus: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", conferenceSupport: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v21, v10

    move-object/from16 v10, v18

    .end local v18    # "conferenceSupport":Ljava/lang/String;
    .local v10, "conferenceSupport":Ljava/lang/String;
    .local v21, "remoteVideoCapa":Z
    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", localVideoRtpPort: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", localVideoRtcpPort: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", RemoteVideoRtpPort: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", RemoteVideoRtcpPort: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v18, v12

    move/from16 v12, v22

    .end local v22    # "remoteVideoRtcpPort":I
    .local v12, "remoteVideoRtcpPort":I
    .local v18, "height":I
    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", ServiceUrn: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1724
    invoke-static {v5}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", retryAfter: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v22, v5

    move/from16 v5, v23

    .end local v23    # "retryAfter":I
    .local v5, "retryAfter":I
    .local v22, "serviceUrn":Ljava/lang/String;
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", historyInfo: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v24

    .end local v24    # "historyInfo":Ljava/lang/String;
    .local v5, "historyInfo":Ljava/lang/String;
    .restart local v23    # "retryAfter":I
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", holdTone: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v27

    .end local v27    # "localHoldTone":Z
    .local v5, "localHoldTone":Z
    .restart local v24    # "historyInfo":Ljava/lang/String;
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", cvoEnabled : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v25

    .end local v25    # "cvoEnabled":Z
    .local v5, "cvoEnabled":Z
    .restart local v27    # "localHoldTone":Z
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", AlertInfo : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v26

    .end local v26    # "alertInfo":Ljava/lang/String;
    .local v5, "alertInfo":Ljava/lang/String;
    .restart local v25    # "cvoEnabled":Z
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", videoCrbtType : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v28

    .end local v28    # "videoCrbtType":I
    .local v5, "videoCrbtType":I
    .restart local v26    # "alertInfo":Ljava/lang/String;
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", cmcDeviceId : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v29

    .end local v29    # "cmcDeviceId":Ljava/lang/String;
    .local v5, "cmcDeviceId":Ljava/lang/String;
    .restart local v28    # "videoCrbtType":I
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", audioRxTrackId : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v17

    .end local v17    # "audioRxTrackId":I
    .local v5, "audioRxTrackId":I
    .restart local v29    # "cmcDeviceId":Ljava/lang/String;
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", cmcCallTime : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v30

    .end local v30    # "cmcCallTime":Ljava/lang/String;
    .local v5, "cmcCallTime":Ljava/lang/String;
    .restart local v17    # "audioRxTrackId":I
    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", featureCaps: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", audioEarlyMediaDir: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1712
    const-string v15, "ResipVolteHandler"

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1737
    if-eqz v10, :cond_1b

    .line 1738
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/volte2/data/CallParams;->setConferenceSupported(Ljava/lang/String;)V

    .line 1741
    :cond_1b
    if-eqz v7, :cond_1e

    .line 1742
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move/from16 v33, v7

    .end local v7    # "isFocus":Z
    .local v33, "isFocus":Z
    const-string v7, "1"

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/volte2/data/CallParams;->setIsFocus(Ljava/lang/String;)V

    .line 1743
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VODAFONE_EG:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->PROXIMUS:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TELENOR_NORWAY:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->AIRTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ZAIN_KSA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->MTN_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ETISALAT_EG:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DIGI_HUNGARY:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->XL_ID:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_1d

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v0, :cond_1c

    const/4 v0, 0x1

    if-eq v1, v0, :cond_1d

    move-object v7, v15

    const/4 v0, 0x5

    if-ne v1, v0, :cond_1f

    goto :goto_1a

    :cond_1c
    move-object v7, v15

    goto :goto_1b

    :cond_1d
    move-object v7, v15

    .line 1749
    :goto_1a
    const/16 v16, 0x0

    goto :goto_1b

    .line 1741
    .end local v33    # "isFocus":Z
    .restart local v7    # "isFocus":Z
    :cond_1e
    move/from16 v33, v7

    move-object v7, v15

    .line 1753
    .end local v7    # "isFocus":Z
    .restart local v33    # "isFocus":Z
    :cond_1f
    :goto_1b
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_23

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TELENOR_SWE:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_23

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VODAFONE_EG:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_23

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_23

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_23

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SWISSCOM:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_23

    .line 1756
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isCanada()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isIndia()Z

    move-result v0

    if-nez v0, :cond_22

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->XL_ID:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v0, :cond_22

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v0, :cond_20

    const/4 v0, 0x1

    if-eq v1, v0, :cond_24

    const/4 v15, 0x5

    if-ne v1, v15, :cond_21

    goto :goto_1c

    :cond_20
    const/4 v0, 0x1

    :cond_21
    const/4 v15, 0x0

    goto :goto_1d

    :cond_22
    const/4 v0, 0x1

    goto :goto_1c

    .line 1753
    :cond_23
    const/4 v0, 0x1

    .line 1756
    :cond_24
    :goto_1c
    move v15, v0

    .line 1759
    .local v15, "disableVideocallBtn":Z
    :goto_1d
    iget-boolean v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    if-eqz v0, :cond_25

    if-eqz v15, :cond_25

    .line 1760
    const/16 v16, 0x0

    .line 1763
    :cond_25
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_REMOTE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    move-object/from16 v30, v10

    move-object/from16 v10, p2

    .end local v10    # "conferenceSupport":Ljava/lang/String;
    .local v30, "conferenceSupport":Ljava/lang/String;
    if-ne v10, v0, :cond_26

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v0, :cond_26

    .line 1764
    const/16 v16, 0x0

    .line 1767
    :cond_26
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_1e

    :cond_27
    move-object/from16 v34, v5

    move/from16 v0, v16

    move/from16 v16, v15

    goto :goto_20

    .line 1768
    :cond_28
    :goto_1e
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x2

    if-ne v1, v0, :cond_29

    const/16 v0, 0xb0

    if-ne v11, v0, :cond_29

    .line 1769
    const-string v0, "force to set modifiable to false for 3G QCIF Video Call"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1770
    const/4 v0, 0x0

    .end local v16    # "modifiable":Z
    .local v0, "modifiable":Z
    goto :goto_1f

    .line 1772
    .end local v0    # "modifiable":Z
    .restart local v16    # "modifiable":Z
    :cond_29
    move/from16 v0, v16

    .end local v16    # "modifiable":Z
    .restart local v0    # "modifiable":Z
    :goto_1f
    move/from16 v16, v15

    .end local v15    # "disableVideocallBtn":Z
    .local v16, "disableVideocallBtn":Z
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v34, v5

    .end local v5    # "cmcCallTime":Ljava/lang/String;
    .local v34, "cmcCallTime":Ljava/lang/String;
    const-string/jumbo v5, "setModifyHeader : "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1773
    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5, v15}, Lcom/sec/internal/ims/volte2/data/CallParams;->setModifyHeader(Ljava/lang/String;)V

    .line 1776
    :goto_20
    move-object/from16 v5, p0

    invoke-direct {v5, v10, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->IsModifiableNeedToBeIgnored(Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;Lcom/sec/internal/ims/util/Mno;)Z

    move-result v15

    if-eqz v15, :cond_2a

    .line 1777
    const/4 v0, 0x0

    .line 1778
    const-string v15, "force to set modifiable to false"

    invoke-static {v7, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1781
    :cond_2a
    sget-object v15, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_LOCAL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    if-eq v10, v15, :cond_2b

    sget-object v15, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_REMOTE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    if-eq v10, v15, :cond_2b

    sget-object v15, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_BOTH:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    if-ne v10, v15, :cond_2d

    :cond_2b
    sget-object v15, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v15, :cond_2c

    sget-object v15, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v15, :cond_2d

    .line 1783
    :cond_2c
    const/4 v0, 0x0

    .line 1784
    const-string v15, "force to set modifiable to false when call is held!!"

    invoke-static {v7, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1787
    :cond_2d
    sget-object v15, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v15, :cond_2e

    const/4 v15, 0x7

    if-ne v1, v15, :cond_2e

    .line 1788
    const/4 v0, 0x1

    .line 1789
    const-string v15, "force to set modifiable to true for Docomo"

    invoke-static {v7, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v15, v0

    goto :goto_21

    .line 1792
    :cond_2e
    move v15, v0

    .end local v0    # "modifiable":Z
    .local v15, "modifiable":Z
    :goto_21
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    const/16 v10, 0x2c5

    if-eq v4, v0, :cond_30

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v0, :cond_2f

    goto :goto_22

    :cond_2f
    move/from16 v0, v19

    goto :goto_23

    :cond_30
    :goto_22
    move/from16 v0, v19

    .end local v19    # "statusCode":I
    .local v0, "statusCode":I
    if-ne v0, v10, :cond_31

    .line 1793
    const-string v10, "deleteTcpClientSocket() at INVITE FLUSH"

    invoke-static {v7, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1794
    iget-object v10, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    .line 1797
    :cond_31
    :goto_23
    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v10

    if-eqz v10, :cond_33

    const/16 v10, 0x196

    if-eq v0, v10, :cond_32

    const/16 v10, 0x198

    if-eq v0, v10, :cond_32

    const/16 v10, 0x2c5

    if-ne v0, v10, :cond_33

    .line 1798
    :cond_32
    const-string v10, "deleteTcpClientSocket() at INVITE FLUSH for KOR"

    invoke-static {v7, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1799
    iget-object v10, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    .line 1802
    :cond_33
    sget-object v10, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_GERMANY:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v10, :cond_34

    const/16 v10, 0x156f

    if-ne v0, v10, :cond_34

    .line 1803
    const-string v10, "Session Terminated by UE"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_34

    .line 1804
    const-string v10, "Remote side ends the call normally."

    invoke-static {v7, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1805
    sget-object v10, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ENDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 1806
    .end local p2    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .local v10, "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    const/4 v0, 0x0

    move v5, v0

    goto :goto_24

    .line 1809
    .end local v10    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .restart local p2    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    :cond_34
    move-object/from16 v10, p2

    move v5, v0

    .end local v0    # "statusCode":I
    .end local p2    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .local v5, "statusCode":I
    .restart local v10    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    :goto_24
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/volte2/data/CallParams;->setLocalVideoRTPPort(I)V

    .line 1810
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setLocalVideoRTCPPort(I)V

    .line 1811
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v14}, Lcom/sec/internal/ims/volte2/data/CallParams;->setRemoteVideoRTPPort(I)V

    .line 1812
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v12}, Lcom/sec/internal/ims/volte2/data/CallParams;->setRemoteVideoRTCPPort(I)V

    .line 1813
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move/from16 v19, v6

    move/from16 v6, v27

    .end local v27    # "localHoldTone":Z
    .local v6, "localHoldTone":Z
    .local v19, "localVideoRtcpPort":I
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setLocalHoldTone(Z)V

    .line 1814
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move-object/from16 v6, v24

    .end local v24    # "historyInfo":Ljava/lang/String;
    .local v6, "historyInfo":Ljava/lang/String;
    .restart local v27    # "localHoldTone":Z
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setHistoryInfo(Ljava/lang/String;)V

    .line 1815
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    if-eqz v25, :cond_35

    move-object/from16 p2, v6

    const/4 v6, 0x0

    goto :goto_25

    :cond_35
    const/16 v24, -0x1

    move-object/from16 p2, v6

    move/from16 v6, v24

    .end local v6    # "historyInfo":Ljava/lang/String;
    .local p2, "historyInfo":Ljava/lang/String;
    :goto_25
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVideoOrientation(I)V

    .line 1816
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move-object/from16 v6, v26

    .end local v26    # "alertInfo":Ljava/lang/String;
    .local v6, "alertInfo":Ljava/lang/String;
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAlertInfo(Ljava/lang/String;)V

    .line 1817
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move/from16 v6, v28

    .end local v28    # "videoCrbtType":I
    .local v6, "videoCrbtType":I
    .restart local v26    # "alertInfo":Ljava/lang/String;
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVideoCrbtType(I)V

    .line 1818
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVideoWidth(I)V

    .line 1819
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move/from16 v6, v18

    .end local v18    # "height":I
    .local v6, "height":I
    .restart local v28    # "videoCrbtType":I
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVideoHeight(I)V

    .line 1820
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move/from16 v6, v17

    .end local v17    # "audioRxTrackId":I
    .local v6, "audioRxTrackId":I
    .restart local v18    # "height":I
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioRxTrackId(I)V

    .line 1821
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setFeatureCaps(Ljava/lang/String;)V

    .line 1822
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioEarlyMediaDir(I)V

    .line 1823
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v3

    .end local v3    # "audioEarlyMediaDir":I
    .local v17, "audioEarlyMediaDir":I
    const-string/jumbo v3, "setVideoOrientation_resip"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v3}, Lcom/sec/internal/ims/volte2/data/CallParams;->getVideoOrientation()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1825
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;-><init>()V

    move-object v3, v0

    .line 1826
    .local v3, "callStateEvent":Lcom/sec/internal/ims/volte2/data/CallStateEvent;
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setCallType(I)V

    .line 1827
    iget v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setSessionID(I)V

    .line 1828
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mPeer:Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setPeerAddr(Lcom/sec/ims/util/NameAddr;)V

    .line 1829
    invoke-virtual {v3, v10}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setState(Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;)V

    .line 1830
    new-instance v0, Lcom/sec/ims/util/SipError;

    invoke-direct {v0, v5, v9}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setErrorCode(Lcom/sec/ims/util/SipError;)V

    .line 1831
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setParams(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 1832
    invoke-virtual {v3, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setRemoteVideoCapa(Z)V

    .line 1833
    move/from16 v24, v1

    move/from16 v1, v23

    .end local v23    # "retryAfter":I
    .local v1, "retryAfter":I
    .local v24, "callType":I
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setRetryAfter(I)V

    .line 1834
    iget-boolean v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setConference(Z)V

    .line 1835
    move-object/from16 v1, v29

    .end local v29    # "cmcDeviceId":Ljava/lang/String;
    .local v1, "cmcDeviceId":Ljava/lang/String;
    .restart local v23    # "retryAfter":I
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setCmcDeviceId(Ljava/lang/String;)V

    .line 1836
    move-object/from16 v1, v34

    .end local v34    # "cmcCallTime":Ljava/lang/String;
    .local v1, "cmcCallTime":Ljava/lang/String;
    .restart local v29    # "cmcDeviceId":Ljava/lang/String;
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setCmcCallTime(Ljava/lang/String;)V

    .line 1838
    if-eqz p3, :cond_44

    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v0

    if-eqz v0, :cond_44

    .line 1839
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v34, v1

    .end local v1    # "cmcCallTime":Ljava/lang/String;
    .restart local v34    # "cmcCallTime":Ljava/lang/String;
    const-string v1, "application/3gpp-ims+xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 1841
    nop

    .line 1842
    :try_start_0
    invoke-virtual/range {p3 .. p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v0

    .line 1841
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeServiceXmlParser;->parseXml(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;

    move-result-object v0

    .line 1843
    .local v0, "as":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mAction:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_7

    move/from16 v35, v5

    .end local v5    # "statusCode":I
    .local v35, "statusCode":I
    :try_start_1
    sget-object v5, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->INITIAL_REGISTRATION:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;
    :try_end_1
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_1 .. :try_end_1} :catch_6

    if-ne v1, v5, :cond_36

    .line 1844
    :try_start_2
    const-string v1, "initial registration handling required!"

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1845
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mAction:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeService(Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;)V

    .line 1846
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mType:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceType(Ljava/lang/String;)V

    .line 1847
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mReason:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceReason(Ljava/lang/String;)V
    :try_end_2
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_2 .. :try_end_2} :catch_1

    .line 1848
    move-object/from16 v1, v22

    .end local v22    # "serviceUrn":Ljava/lang/String;
    .local v1, "serviceUrn":Ljava/lang/String;
    :try_start_3
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceUrn(Ljava/lang/String;)V
    :try_end_3
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_3 .. :try_end_3} :catch_0

    move/from16 v22, v6

    move-object/from16 v32, v8

    goto/16 :goto_2b

    .line 1891
    .end local v0    # "as":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;
    :catch_0
    move-exception v0

    move/from16 v22, v6

    move-object/from16 v32, v8

    goto/16 :goto_2c

    .end local v1    # "serviceUrn":Ljava/lang/String;
    .restart local v22    # "serviceUrn":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object/from16 v1, v22

    move/from16 v22, v6

    move-object/from16 v32, v8

    .end local v22    # "serviceUrn":Ljava/lang/String;
    .restart local v1    # "serviceUrn":Ljava/lang/String;
    goto/16 :goto_2c

    .line 1849
    .end local v1    # "serviceUrn":Ljava/lang/String;
    .restart local v0    # "as":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;
    .restart local v22    # "serviceUrn":Ljava/lang/String;
    :cond_36
    move-object/from16 v1, v22

    .end local v22    # "serviceUrn":Ljava/lang/String;
    .restart local v1    # "serviceUrn":Ljava/lang/String;
    :try_start_4
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mAction:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;
    :try_end_4
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_4 .. :try_end_4} :catch_5

    move/from16 v22, v6

    .end local v6    # "audioRxTrackId":I
    .local v22, "audioRxTrackId":I
    :try_start_5
    sget-object v6, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->EMERGENCY_REGISTRATION:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;
    :try_end_5
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_5 .. :try_end_5} :catch_4

    if-eq v5, v6, :cond_39

    :try_start_6
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mAction:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    sget-object v6, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->EMERGENCY:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    if-ne v5, v6, :cond_37

    goto :goto_26

    .line 1884
    :cond_37
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v4, v5, :cond_38

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_38

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mType:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_38

    .line 1885
    const-string v5, "For CMCC emergency call alternative-service handling required!"

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1886
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mType:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceType(Ljava/lang/String;)V

    .line 1887
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mReason:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceReason(Ljava/lang/String;)V

    .line 1888
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceUrn(Ljava/lang/String;)V
    :try_end_6
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_6 .. :try_end_6} :catch_2

    move-object/from16 v32, v8

    goto/16 :goto_2b

    .line 1884
    :cond_38
    move-object/from16 v32, v8

    goto/16 :goto_2b

    .line 1891
    .end local v0    # "as":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;
    :catch_2
    move-exception v0

    move-object/from16 v32, v8

    goto/16 :goto_2c

    .line 1851
    .restart local v0    # "as":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;
    :cond_39
    :goto_26
    :try_start_7
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_POLAND:Lcom/sec/internal/ims/util/Mno;
    :try_end_7
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_7 .. :try_end_7} :catch_4

    if-eq v4, v5, :cond_3b

    :try_start_8
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_BELGIUM:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_3b

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_3b

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_LUXEMBOURG:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_3b

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->ORANGE_SLOVAKIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_3b

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->MYTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_3b

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->GCF:Lcom/sec/internal/ims/util/Mno;
    :try_end_8
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_8 .. :try_end_8} :catch_2

    if-ne v4, v5, :cond_3a

    goto :goto_27

    :cond_3a
    const/16 v32, 0x0

    goto :goto_28

    :cond_3b
    :goto_27
    const/16 v32, 0x1

    :goto_28
    move/from16 v5, v32

    .line 1859
    .local v5, "mnoNeedCheckForAlterHandle":Z
    const-string/jumbo v6, "urn:service:sos"

    if-eqz v5, :cond_3d

    :try_start_9
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v20

    if-nez v20, :cond_3d

    .line 1860
    move/from16 v20, v5

    .end local v5    # "mnoNeedCheckForAlterHandle":Z
    .local v20, "mnoNeedCheckForAlterHandle":Z
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3c

    sget-object v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mMainSosSubserviceSet:Ljava/util/Set;

    invoke-interface {v5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3c

    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1861
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v5
    :try_end_9
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_9 .. :try_end_9} :catch_4

    move-object/from16 v32, v8

    .end local v8    # "featureCaps":Ljava/lang/String;
    .local v32, "featureCaps":Ljava/lang/String;
    :try_start_a
    iget-object v8, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/imsservice/PdnController;->getEmcBsIndication(I)Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v5

    sget-object v8, Lcom/sec/internal/ims/util/EmcBsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/EmcBsIndication;

    if-ne v5, v8, :cond_3e

    .line 1863
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "alternative-service handling NOT required! serviceUrn: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " eMCBS: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1864
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPdnController()Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v6

    iget-object v8, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v8

    invoke-virtual {v6, v8}, Lcom/sec/internal/ims/imsservice/PdnController;->getEmcBsIndication(I)Lcom/sec/internal/ims/util/EmcBsIndication;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1863
    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    .line 1860
    .end local v32    # "featureCaps":Ljava/lang/String;
    .restart local v8    # "featureCaps":Ljava/lang/String;
    :cond_3c
    move-object/from16 v32, v8

    .end local v8    # "featureCaps":Ljava/lang/String;
    .restart local v32    # "featureCaps":Ljava/lang/String;
    goto :goto_29

    .line 1859
    .end local v20    # "mnoNeedCheckForAlterHandle":Z
    .end local v32    # "featureCaps":Ljava/lang/String;
    .restart local v5    # "mnoNeedCheckForAlterHandle":Z
    .restart local v8    # "featureCaps":Ljava/lang/String;
    :cond_3d
    move/from16 v20, v5

    move-object/from16 v32, v8

    .line 1865
    .end local v5    # "mnoNeedCheckForAlterHandle":Z
    .end local v8    # "featureCaps":Ljava/lang/String;
    .restart local v20    # "mnoNeedCheckForAlterHandle":Z
    .restart local v32    # "featureCaps":Ljava/lang/String;
    :cond_3e
    :goto_29
    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getSosUrnRequired()Z

    move-result v5

    if-eqz v5, :cond_40

    .line 1866
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3f

    .line 1867
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_40

    .line 1868
    :cond_3f
    const-string v5, "alternative-service handling NOT required!"

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    .line 1871
    :cond_40
    const-string v5, "alternative-service handling required!"

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1872
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mAction:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeService(Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;)V

    .line 1873
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mType:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceType(Ljava/lang/String;)V

    .line 1874
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mReason:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceReason(Ljava/lang/String;)V

    .line 1875
    sget-object v5, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v4, v5, :cond_41

    invoke-virtual {v4}, Lcom/sec/internal/ims/util/Mno;->isEur()Z

    move-result v5

    if-eqz v5, :cond_42

    :cond_41
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_42

    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;->mAction:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    sget-object v8, Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;->EMERGENCY_REGISTRATION:Lcom/sec/internal/ims/volte2/data/CallStateEvent$ALTERNATIVE_SERVICE;

    if-ne v5, v8, :cond_42

    .line 1877
    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceUrn(Ljava/lang/String;)V

    goto :goto_2a

    .line 1880
    :cond_42
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setAlternativeServiceUrn(Ljava/lang/String;)V
    :try_end_a
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_a .. :try_end_a} :catch_3

    .line 1883
    .end local v20    # "mnoNeedCheckForAlterHandle":Z
    :goto_2a
    nop

    .line 1893
    .end local v0    # "as":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AlternativeService;
    :goto_2b
    goto :goto_2d

    .line 1891
    :catch_3
    move-exception v0

    goto :goto_2c

    .end local v32    # "featureCaps":Ljava/lang/String;
    .restart local v8    # "featureCaps":Ljava/lang/String;
    :catch_4
    move-exception v0

    move-object/from16 v32, v8

    .end local v8    # "featureCaps":Ljava/lang/String;
    .restart local v32    # "featureCaps":Ljava/lang/String;
    goto :goto_2c

    .end local v22    # "audioRxTrackId":I
    .end local v32    # "featureCaps":Ljava/lang/String;
    .restart local v6    # "audioRxTrackId":I
    .restart local v8    # "featureCaps":Ljava/lang/String;
    :catch_5
    move-exception v0

    move/from16 v22, v6

    move-object/from16 v32, v8

    .end local v6    # "audioRxTrackId":I
    .end local v8    # "featureCaps":Ljava/lang/String;
    .restart local v22    # "audioRxTrackId":I
    .restart local v32    # "featureCaps":Ljava/lang/String;
    goto :goto_2c

    .end local v1    # "serviceUrn":Ljava/lang/String;
    .end local v32    # "featureCaps":Ljava/lang/String;
    .restart local v6    # "audioRxTrackId":I
    .restart local v8    # "featureCaps":Ljava/lang/String;
    .local v22, "serviceUrn":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object/from16 v32, v8

    move-object/from16 v1, v22

    move/from16 v22, v6

    .end local v6    # "audioRxTrackId":I
    .end local v8    # "featureCaps":Ljava/lang/String;
    .restart local v1    # "serviceUrn":Ljava/lang/String;
    .local v22, "audioRxTrackId":I
    .restart local v32    # "featureCaps":Ljava/lang/String;
    goto :goto_2c

    .end local v1    # "serviceUrn":Ljava/lang/String;
    .end local v32    # "featureCaps":Ljava/lang/String;
    .end local v35    # "statusCode":I
    .local v5, "statusCode":I
    .restart local v6    # "audioRxTrackId":I
    .restart local v8    # "featureCaps":Ljava/lang/String;
    .local v22, "serviceUrn":Ljava/lang/String;
    :catch_7
    move-exception v0

    move/from16 v35, v5

    move-object/from16 v32, v8

    move-object/from16 v1, v22

    move/from16 v22, v6

    .line 1892
    .end local v5    # "statusCode":I
    .end local v6    # "audioRxTrackId":I
    .end local v8    # "featureCaps":Ljava/lang/String;
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    .restart local v1    # "serviceUrn":Ljava/lang/String;
    .local v22, "audioRxTrackId":I
    .restart local v32    # "featureCaps":Ljava/lang/String;
    .restart local v35    # "statusCode":I
    :goto_2c
    const-string v5, "notifyCallStatus: error parsing AlternativeService xml"

    invoke-static {v7, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2d

    .line 1839
    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    .end local v1    # "serviceUrn":Ljava/lang/String;
    .end local v32    # "featureCaps":Ljava/lang/String;
    .end local v35    # "statusCode":I
    .restart local v5    # "statusCode":I
    .restart local v6    # "audioRxTrackId":I
    .restart local v8    # "featureCaps":Ljava/lang/String;
    .local v22, "serviceUrn":Ljava/lang/String;
    :cond_43
    move/from16 v35, v5

    move-object/from16 v32, v8

    move-object/from16 v1, v22

    move/from16 v22, v6

    .end local v5    # "statusCode":I
    .end local v6    # "audioRxTrackId":I
    .end local v8    # "featureCaps":Ljava/lang/String;
    .restart local v1    # "serviceUrn":Ljava/lang/String;
    .local v22, "audioRxTrackId":I
    .restart local v32    # "featureCaps":Ljava/lang/String;
    .restart local v35    # "statusCode":I
    goto :goto_2d

    .line 1838
    .end local v32    # "featureCaps":Ljava/lang/String;
    .end local v34    # "cmcCallTime":Ljava/lang/String;
    .end local v35    # "statusCode":I
    .local v1, "cmcCallTime":Ljava/lang/String;
    .restart local v5    # "statusCode":I
    .restart local v6    # "audioRxTrackId":I
    .restart local v8    # "featureCaps":Ljava/lang/String;
    .local v22, "serviceUrn":Ljava/lang/String;
    :cond_44
    move-object/from16 v34, v1

    move/from16 v35, v5

    move-object/from16 v32, v8

    move-object/from16 v1, v22

    move/from16 v22, v6

    .line 1896
    .end local v5    # "statusCode":I
    .end local v6    # "audioRxTrackId":I
    .end local v8    # "featureCaps":Ljava/lang/String;
    .local v1, "serviceUrn":Ljava/lang/String;
    .local v22, "audioRxTrackId":I
    .restart local v32    # "featureCaps":Ljava/lang/String;
    .restart local v34    # "cmcCallTime":Ljava/lang/String;
    .restart local v35    # "statusCode":I
    :goto_2d
    move/from16 v5, p4

    if-lez v5, :cond_45

    .line 1897
    const/16 v0, 0xc8

    move-object/from16 v6, p0

    move/from16 v7, v35

    .end local v35    # "statusCode":I
    .local v7, "statusCode":I
    invoke-virtual {v6, v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    move-object v8, v1

    .end local v1    # "serviceUrn":Ljava/lang/String;
    .local v8, "serviceUrn":Ljava/lang/String;
    int-to-long v1, v5

    invoke-virtual {v6, v0, v1, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1899
    return-void

    .line 1901
    .end local v7    # "statusCode":I
    .end local v8    # "serviceUrn":Ljava/lang/String;
    .restart local v1    # "serviceUrn":Ljava/lang/String;
    .restart local v35    # "statusCode":I
    :cond_45
    move-object/from16 v6, p0

    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1902
    return-void
.end method

.method private notifyIncomingCall(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)V
    .locals 16
    .param p1, "call"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .param p2, "cs"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    .line 1634
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "ResipVolteHandler"

    if-nez v1, :cond_0

    .line 1635
    const-string v3, "notifyIncomingCall : incoming call instance is null!!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1636
    return-void

    .line 1639
    :cond_0
    const/4 v3, 0x1

    if-eqz p2, :cond_1

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v4

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeBackward(I)I

    move-result v4

    goto :goto_0

    .line 1640
    :cond_1
    move v4, v3

    :goto_0
    nop

    .line 1642
    .local v4, "callType":I
    const/4 v5, 0x0

    .line 1643
    .local v5, "hasRemoteVideoCapa":Z
    const/16 v6, 0x1e0

    .line 1644
    .local v6, "width":I
    const/16 v7, 0x280

    .line 1645
    .local v7, "height":I
    if-eqz p2, :cond_6

    .line 1646
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteVideoCapa()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_2

    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getLocalVideoCapa(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_1

    :cond_2
    move v3, v9

    .line 1647
    .end local v5    # "hasRemoteVideoCapa":Z
    .local v3, "hasRemoteVideoCapa":Z
    :goto_1
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->width()J

    move-result-wide v10

    long-to-int v6, v10

    .line 1648
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->height()J

    move-result-wide v10

    long-to-int v7, v10

    .line 1650
    iget-object v5, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 1651
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->isFocus()Z

    move-result v8

    if-eqz v8, :cond_4

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v8, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v8, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v8, :cond_3

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v8, :cond_4

    .line 1653
    :cond_3
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    const-string v10, "1"

    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/volte2/data/CallParams;->setIsFocus(Ljava/lang/String;)V

    .line 1655
    :cond_4
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->cvoEnabled()Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_2

    :cond_5
    const/4 v9, -0x1

    :goto_2
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVideoOrientation(I)V

    move v14, v3

    move v3, v6

    move v13, v7

    goto :goto_3

    .line 1645
    .end local v3    # "hasRemoteVideoCapa":Z
    .local v5, "hasRemoteVideoCapa":Z
    :cond_6
    move v14, v5

    move v3, v6

    move v13, v7

    .line 1658
    .end local v5    # "hasRemoteVideoCapa":Z
    .end local v6    # "width":I
    .end local v7    # "height":I
    .local v3, "width":I
    .local v13, "height":I
    .local v14, "hasRemoteVideoCapa":Z
    :goto_3
    iget-object v5, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVideoWidth(I)V

    .line 1659
    iget-object v5, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v5, v13}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVideoHeight(I)V

    .line 1661
    new-instance v15, Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;

    iget-object v5, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v6

    iget v7, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mPeer:Lcom/sec/ims/util/NameAddr;

    const/4 v10, 0x0

    iget-object v12, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move-object v5, v15

    move v8, v4

    move v11, v14

    invoke-direct/range {v5 .. v12}, Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;-><init>(Lcom/sec/ims/ImsRegistration;IILcom/sec/ims/util/NameAddr;ZZLcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 1664
    .local v5, "incomingCallEvent":Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "notifyIncomingCall() session: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", callType: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1667
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mIncomingCallEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1668
    return-void
.end method

.method private notifyUssdEvent(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)V
    .locals 9
    .param p1, "call"    # Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .param p2, "state"    # Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;
    .param p3, "cs"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    .line 1556
    iget-object v0, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 1557
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyUssdEvent() session: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ResipVolteHandler"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1558
    new-instance v1, Lcom/sec/internal/ims/volte2/data/UssdEvent;

    invoke-direct {v1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;-><init>()V

    .line 1559
    .local v1, "ussdEvent":Lcom/sec/internal/ims/volte2/data/UssdEvent;
    iget v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setSessionID(I)V

    .line 1561
    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setState(Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;)V

    .line 1563
    sget-object v3, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_RESPONSE:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    if-ne p2, v3, :cond_0

    .line 1564
    new-instance v2, Lcom/sec/ims/util/SipError;

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->reasonPhrase()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setErrorCode(Lcom/sec/ims/util/SipError;)V

    goto/16 :goto_5

    .line 1565
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_INDICATION:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    if-ne p2, v3, :cond_8

    .line 1566
    const/4 v3, 0x0

    if-eqz p3, :cond_7

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 1567
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "application/vnd.3gpp.ussd+xml"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    .line 1569
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdXmlParser;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdXmlParser;

    move-result-object v4

    iget-object v6, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1570
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v6

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v7

    .line 1569
    invoke-static {v4, v6, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdXmlParser;->access$100(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdXmlParser;ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;

    move-result-object v4

    .line 1571
    .local v4, "ur":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;
    nop

    .line 1572
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->state()I

    move-result v6

    const/16 v7, 0xb

    if-ne v6, v7, :cond_1

    move v6, v5

    goto :goto_0

    :cond_1
    move v6, v3

    .line 1571
    :goto_0
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;->getVolteConstantsUssdStatus(Z)I

    move-result v6

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setStatus(I)V

    .line 1573
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isTmobile()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->isLatin()Z

    move-result v6

    if-nez v6, :cond_2

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->AIRTEL:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v6, :cond_2

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->MTN_IRAN:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v6, :cond_2

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->VODAFONE_INDIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v6, :cond_2

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->MTS_RUSSIA:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v6, :cond_2

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->TELENOR_HUNGARY:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v6, :cond_3

    .line 1575
    :cond_2
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getStatus()I

    move-result v6

    if-ne v6, v5, :cond_3

    iget-boolean v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;->hasErrorCode:Z

    if-eqz v5, :cond_3

    .line 1576
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setData(Ljava/lang/Object;)V

    .line 1577
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "notifyUssdEvent() mno: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1579
    :cond_3
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;->mString:Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setData(Ljava/lang/Object;)V

    .line 1585
    :goto_1
    const/16 v5, 0x94

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setDCS(I)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v4    # "ur":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$UssdReceived;
    goto :goto_2

    .line 1586
    :catch_0
    move-exception v4

    .line 1587
    .local v4, "e":Ljava/lang/Exception;
    const-string v5, "notifyCallStatus: error parsing USSD xml"

    invoke-static {v2, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1588
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_2
    goto :goto_4

    .line 1589
    :cond_4
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v4

    const-string v6, "application/ussd"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 1591
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->rawContentsLength()I

    move-result v4

    .line 1592
    .local v4, "size":I
    new-array v6, v4, [B

    .line 1594
    .local v6, "buffer":[B
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_3
    if-ge v7, v4, :cond_5

    .line 1595
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->rawContents(I)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v6, v7

    .line 1594
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 1598
    .end local v7    # "i":I
    :cond_5
    array-length v7, v6

    .line 1600
    .local v7, "length":I
    if-le v7, v5, :cond_6

    add-int/lit8 v8, v7, -0x1

    aget-byte v8, v6, v8

    if-nez v8, :cond_6

    .line 1601
    const-string v8, "Remove invalid last byte (0x00)"

    invoke-static {v2, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1602
    add-int/lit8 v7, v7, -0x1

    .line 1605
    :cond_6
    new-array v2, v7, [B

    .line 1606
    .local v2, "ussdData":[B
    invoke-static {v6, v3, v2, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1607
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setData(Ljava/lang/Object;)V

    .line 1608
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setStatus(I)V

    .line 1609
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setDCS(I)V

    .line 1613
    .end local v2    # "ussdData":[B
    .end local v4    # "size":I
    .end local v6    # "buffer":[B
    .end local v7    # "length":I
    :cond_7
    :goto_4
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->getData()[B

    move-result-object v2

    if-nez v2, :cond_8

    .line 1614
    new-array v2, v3, [B

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setData(Ljava/lang/Object;)V

    .line 1615
    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setStatus(I)V

    .line 1620
    :cond_8
    :goto_5
    if-eqz p3, :cond_9

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isCSFBbySIPErrorCode(I)Z

    move-result v2

    if-eqz v2, :cond_9

    sget-object v2, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_RESPONSE:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    if-eq p2, v2, :cond_9

    .line 1622
    new-instance v2, Lcom/sec/internal/ims/volte2/data/UssdEvent;

    invoke-direct {v2}, Lcom/sec/internal/ims/volte2/data/UssdEvent;-><init>()V

    .line 1623
    .local v2, "ussdError":Lcom/sec/internal/ims/volte2/data/UssdEvent;
    iget v3, p1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setSessionID(I)V

    .line 1624
    sget-object v3, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_ERROR:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setState(Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;)V

    .line 1625
    new-instance v3, Lcom/sec/ims/util/SipError;

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->reasonPhrase()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setErrorCode(Lcom/sec/ims/util/SipError;)V

    .line 1626
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mUssdEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1627
    return-void

    .line 1630
    .end local v2    # "ussdError":Lcom/sec/internal/ims/volte2/data/UssdEvent;
    :cond_9
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mUssdEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 1631
    return-void
.end method

.method private onCallStateChange(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 17
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2051
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v2, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;

    .line 2052
    .local v3, "cs":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->session()J

    move-result-wide v4

    long-to-int v4, v4

    .line 2053
    .local v4, "sessionId":I
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->state()I

    move-result v5

    .line 2055
    .local v5, "state":I
    const/4 v0, 0x0

    .line 2056
    .local v0, "phoneId":I
    invoke-direct {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v6

    .line 2057
    .local v6, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v6, :cond_0

    iget-object v7, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    if-eqz v7, :cond_0

    .line 2058
    iget-object v7, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v0

    move v7, v0

    goto :goto_0

    .line 2061
    :cond_0
    move v7, v0

    .end local v0    # "phoneId":I
    .local v7, "phoneId":I
    :goto_0
    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    .line 2062
    .local v8, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onCallStateChange() session: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " state: "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->state()I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " calltype : "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2063
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2062
    const-string v9, "ResipVolteHandler"

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2065
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const/16 v9, 0x12

    const/16 v10, 0xe

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x6

    const/16 v14, 0xb

    if-ne v8, v0, :cond_6

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v0

    if-ne v0, v13, :cond_6

    if-eq v5, v12, :cond_1

    if-eq v5, v14, :cond_1

    if-eq v5, v10, :cond_1

    if-ne v5, v9, :cond_6

    .line 2070
    :cond_1
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v9

    .line 2071
    move/from16 v16, v11

    move/from16 v0, v16

    .local v0, "i":I
    :goto_1
    :try_start_0
    iget-object v11, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v11}, Landroid/util/SparseArray;->size()I

    move-result v11

    if-ge v0, v11, :cond_5

    .line 2072
    iget-object v11, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v11, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v11

    .line 2073
    .local v11, "key":I
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v10, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 2074
    .local v10, "tempCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v10, :cond_2

    .line 2075
    const-string v14, "ResipVolteHandler"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "candidate callType :  "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v15, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v14, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2077
    :cond_2
    if-eqz v10, :cond_4

    iget v12, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    const/4 v14, 0x2

    if-eq v12, v14, :cond_3

    iget v12, v10, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    if-ne v12, v13, :cond_4

    .line 2080
    :cond_3
    const-string v12, "ResipVolteHandler"

    const-string v14, "Find conference call!!"

    invoke-static {v12, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2081
    move-object v6, v10

    .line 2082
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v12

    iput v12, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 2083
    const/4 v12, 0x1

    iput-boolean v12, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    .line 2084
    goto :goto_2

    .line 2071
    .end local v10    # "tempCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .end local v11    # "key":I
    :cond_4
    add-int/lit8 v0, v0, 0x1

    const/16 v10, 0xe

    const/4 v11, 0x0

    const/16 v12, 0x8

    const/16 v14, 0xb

    goto :goto_1

    .line 2087
    .end local v0    # "i":I
    :cond_5
    :goto_2
    monitor-exit v9

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 2090
    :cond_6
    :goto_3
    if-nez v6, :cond_8

    .line 2091
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onCallStateChange: unknown sessionId "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v9, "ResipVolteHandler"

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2092
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v0, :cond_7

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v9

    const-wide/16 v11, 0x2c4

    cmp-long v0, v9, v11

    if-nez v0, :cond_7

    .line 2093
    const-string v0, "ResipVolteHandler"

    const-string v9, "onCallStateChange: notifyCallStatus if 708"

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2094
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;-><init>()V

    .line 2095
    .local v0, "callStateEvent":Lcom/sec/internal/ims/volte2/data/CallStateEvent;
    new-instance v9, Lcom/sec/ims/util/SipError;

    const/16 v10, 0x2c4

    invoke-direct {v9, v10}, Lcom/sec/ims/util/SipError;-><init>(I)V

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setErrorCode(Lcom/sec/ims/util/SipError;)V

    .line 2096
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2098
    .end local v0    # "callStateEvent":Lcom/sec/internal/ims/volte2/data/CallStateEvent;
    :cond_7
    return-void

    .line 2101
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v0, :cond_b

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v0

    if-eq v0, v13, :cond_9

    .line 2102
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v0

    const/4 v9, 0x5

    if-ne v0, v9, :cond_b

    :cond_9
    const/16 v0, 0x8

    if-eq v5, v0, :cond_a

    const/16 v0, 0xb

    if-eq v5, v0, :cond_a

    const/16 v0, 0xe

    if-eq v5, v0, :cond_a

    const/16 v0, 0x12

    if-ne v5, v0, :cond_b

    .line 2107
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    .line 2110
    :cond_b
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v0

    const/16 v9, 0xc

    if-ne v0, v9, :cond_f

    .line 2111
    const/16 v0, 0x8

    if-ne v5, v0, :cond_c

    .line 2112
    sget-object v0, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_RESPONSE:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    invoke-direct {v1, v6, v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->notifyUssdEvent(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)V

    goto :goto_4

    .line 2113
    :cond_c
    const/16 v0, 0xb

    if-ne v5, v0, :cond_d

    .line 2114
    sget-object v0, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_INDICATION:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    invoke-direct {v1, v6, v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->notifyUssdEvent(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)V

    .line 2115
    invoke-direct {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->removeCall(I)V

    .line 2116
    return-void

    .line 2117
    :cond_d
    const/16 v0, 0x11

    if-ne v5, v0, :cond_e

    .line 2118
    sget-object v0, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_INDICATION:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    invoke-direct {v1, v6, v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->notifyUssdEvent(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)V

    goto :goto_4

    .line 2119
    :cond_e
    const/16 v0, 0x13

    if-ne v5, v0, :cond_f

    .line 2120
    sget-object v0, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_RESPONSE:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    invoke-direct {v1, v6, v0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->notifyUssdEvent(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)V

    .line 2125
    :cond_f
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "audioCodec="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2126
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->audioCodecName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " remoteMmtelCapa="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2127
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteMmtelCapa()Z

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, " remoteVideoCapa="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteVideoCapa()Z

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, " height="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2128
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->height()J

    move-result-wide v9

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " width="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->width()J

    move-result-wide v9

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " isFocus="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2129
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->isFocus()Z

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2125
    const-string v9, "ResipVolteHandler"

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2130
    const/high16 v0, 0x30000000

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2131
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->audioCodecName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2132
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteVideoCapa()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-direct {v1, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getLocalVideoCapa(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)Z

    move-result v10

    if-eqz v10, :cond_10

    const/4 v10, 0x1

    goto :goto_5

    :cond_10
    const/4 v10, 0x0

    :goto_5
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2133
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->height()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->width()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->isFocus()Z

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2130
    invoke-static {v0, v9}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2134
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    .line 2135
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->audioCodecName()Ljava/lang/String;

    move-result-object v9

    .line 2136
    .local v9, "audioCodec":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "onCallStateChange: audioCodec "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v10, "ResipVolteHandler"

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2138
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/volte2/data/CallParams;->setisHDIcon(I)V

    .line 2141
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v8, v0, :cond_11

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v0, :cond_12

    :cond_11
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->remoteMmtelCapa()Z

    move-result v0

    if-nez v0, :cond_12

    .line 2142
    const-string v0, "ResipVolteHandler"

    const-string v10, "disable HD icon by remote doesn\'t have MMTEL capability"

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2143
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/volte2/data/CallParams;->setisHDIcon(I)V

    .line 2146
    :cond_12
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    .line 2147
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    goto :goto_6

    .line 2148
    :cond_13
    const/4 v0, 0x4

    if-ne v5, v0, :cond_14

    .line 2149
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 2150
    const-string v0, "ResipVolteHandler"

    const-string v10, "KOR model need to update audio codec as NULL"

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2151
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    .line 2155
    :cond_14
    :goto_6
    const/4 v0, 0x3

    if-ne v5, v0, :cond_15

    .line 2156
    invoke-direct {v1, v6, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->notifyIncomingCall(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;)V

    .line 2157
    const-string v0, "ResipVolteHandler"

    const-string v10, "onCallStateChange: Incoming call event"

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2158
    return-void

    .line 2161
    :cond_15
    const/16 v0, 0xa

    if-ne v5, v0, :cond_16

    .line 2162
    iget-object v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/volte2/data/CallParams;->setIndicationFlag(I)V

    .line 2165
    :cond_16
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v10

    long-to-int v0, v10

    invoke-direct {v1, v5, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToVolteState(II)Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    move-result-object v10

    .line 2166
    .local v10, "callState":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    if-nez v10, :cond_17

    .line 2167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onCallStateChange: unknown event "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v11, "ResipVolteHandler"

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2168
    return-void

    .line 2171
    :cond_17
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->callType()I

    move-result v0

    iput v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 2173
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->EXTEND_TO_CONFERENCE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    if-ne v10, v0, :cond_18

    .line 2174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "extend to conference event "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v11

    long-to-int v11, v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v11, "ResipVolteHandler"

    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2177
    :cond_18
    const/4 v0, -0x1

    invoke-direct {v1, v6, v10, v3, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->notifyCallStatus(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;I)V

    .line 2179
    const/16 v0, 0xb

    if-ne v5, v0, :cond_1d

    .line 2182
    iget-boolean v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    if-eqz v0, :cond_1a

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v11

    long-to-int v0, v11

    const/16 v11, 0x320

    if-eq v0, v11, :cond_19

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v11

    long-to-int v0, v11

    const/16 v11, 0x25e

    if-ne v0, v11, :cond_1a

    invoke-virtual {v8}, Lcom/sec/internal/ims/util/Mno;->isChn()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 2183
    :cond_19
    const-string v0, "ResipVolteHandler"

    const-string v11, "conference call error received; don\'t remove session yet."

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    .line 2184
    :cond_1a
    iget-boolean v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v0, :cond_1b

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v11

    long-to-int v0, v11

    if-nez v0, :cond_1b

    .line 2185
    const-string v0, "ResipVolteHandler"

    const-string v11, "conference call is ended; clear all call List"

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2186
    iget-object v11, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v11

    .line 2187
    :try_start_1
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 2188
    monitor-exit v11

    goto :goto_7

    :catchall_1
    move-exception v0

    monitor-exit v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v0

    .line 2189
    :cond_1b
    iget-boolean v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    if-eqz v0, :cond_1c

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/CallStatus;->statusCode()J

    move-result-wide v11

    long-to-int v0, v11

    const/16 v11, 0x1e6

    if-eq v0, v11, :cond_1d

    .line 2190
    :cond_1c
    invoke-direct {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->removeCall(I)V

    .line 2193
    :cond_1d
    :goto_7
    return-void
.end method

.method private onCdpnInfoReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 2
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2636
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 2637
    .local v0, "calledParyNumber":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2638
    return-void
.end method

.method private onConferenceUpdate(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 17
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2428
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v2, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;

    .line 2430
    .local v3, "cc":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onConferenceUpdate: session "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2431
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->session()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " event "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->event()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2430
    const-string v4, "ResipVolteHandler"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2433
    const/4 v0, 0x0

    .line 2434
    .local v0, "phoneId":I
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->session()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-direct {v1, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v4

    .line 2435
    .local v4, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v4, :cond_0

    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    if-eqz v5, :cond_0

    .line 2436
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v0

    move v5, v0

    goto :goto_0

    .line 2439
    :cond_0
    move v5, v0

    .end local v0    # "phoneId":I
    .local v5, "phoneId":I
    :goto_0
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v6, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v6, :cond_4

    .line 2440
    iget-object v6, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v6

    .line 2441
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    :try_start_0
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v0, v7, :cond_3

    .line 2442
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v7

    .line 2443
    .local v7, "key":I
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v8, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 2444
    .local v8, "tempCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-eqz v8, :cond_1

    .line 2445
    const-string v9, "ResipVolteHandler"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "tempCall.mCallType :  "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2447
    :cond_1
    if-eqz v8, :cond_2

    iget v9, v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    const/4 v10, 0x6

    if-ne v9, v10, :cond_2

    .line 2448
    const-string v9, "ResipVolteHandler"

    const-string v10, "Find confcall!!"

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2449
    move-object v4, v8

    .line 2450
    goto :goto_2

    .line 2441
    .end local v7    # "key":I
    .end local v8    # "tempCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2453
    .end local v0    # "i":I
    :cond_3
    :goto_2
    monitor-exit v6

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 2456
    :cond_4
    :goto_3
    if-nez v4, :cond_5

    .line 2457
    const-string v0, "ResipVolteHandler"

    const-string v6, "onConferenceUpdate: session not found."

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2458
    return-void

    .line 2461
    :cond_5
    iget v0, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    .line 2462
    .local v0, "sessionId":I
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->event()I

    move-result v6

    .line 2464
    .local v6, "event":I
    new-instance v7, Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    invoke-direct {v7}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;-><init>()V

    .line 2465
    .local v7, "callStateEvent":Lcom/sec/internal/ims/volte2/data/CallStateEvent;
    iget v8, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    invoke-direct {v1, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeBackward(I)I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setCallType(I)V

    .line 2466
    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setSessionID(I)V

    .line 2467
    iget-object v8, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setParams(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 2468
    iget-boolean v8, v4, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setConference(Z)V

    .line 2471
    if-nez v6, :cond_9

    .line 2472
    sget-object v9, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_ADDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 2474
    .local v9, "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 2475
    .local v10, "added":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;>;"
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_4
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participantsLength()I

    move-result v12

    if-ge v11, v12, :cond_6

    .line 2476
    invoke-virtual {v3, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participants(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    move-result-object v12

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2475
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 2478
    .end local v11    # "i":I
    :cond_6
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    .line 2479
    .local v12, "p":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "onConferenceUpdate: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " added.  partid "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2480
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->participantid()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 2479
    const-string v14, "ResipVolteHandler"

    invoke-static {v14, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2481
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->status()I

    move-result v13

    invoke-direct {v1, v13}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getParticipantStatus(I)I

    move-result v13

    .line 2482
    .local v13, "participantState":I
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->sessionId()J

    move-result-wide v14

    long-to-int v14, v14

    .line 2483
    .local v14, "participantSessionId":I
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v9

    .end local v9    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .local v16, "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->participantid()J

    move-result-wide v8

    long-to-int v8, v8

    invoke-virtual {v7, v15, v8, v14, v13}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->addUpdatedParticipantsList(Ljava/lang/String;III)V

    .line 2486
    const/4 v8, 0x2

    if-ne v13, v8, :cond_7

    .line 2487
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Session ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ") join to conference"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ResipVolteHandler"

    invoke-static {v9, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2488
    new-instance v8, Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    sget-object v9, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_ADDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;-><init>(Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;)V

    .line 2490
    .local v8, "participantStateEvent":Lcom/sec/internal/ims/volte2/data/CallStateEvent;
    invoke-virtual {v8, v14}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setSessionID(I)V

    .line 2491
    iget-object v9, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2493
    .end local v8    # "participantStateEvent":Lcom/sec/internal/ims/volte2/data/CallStateEvent;
    .end local v12    # "p":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    .end local v13    # "participantState":I
    .end local v14    # "participantSessionId":I
    :cond_7
    move-object/from16 v9, v16

    goto/16 :goto_5

    .line 2478
    .end local v16    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .restart local v9    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    :cond_8
    move-object/from16 v16, v9

    .line 2494
    .end local v9    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .end local v10    # "added":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;>;"
    .restart local v16    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    goto/16 :goto_a

    .end local v16    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    :cond_9
    const/4 v8, 0x1

    if-ne v6, v8, :cond_c

    .line 2495
    sget-object v9, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_REMOVED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 2497
    .restart local v9    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 2498
    .local v8, "removed":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;>;"
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_6
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participantsLength()I

    move-result v11

    if-ge v10, v11, :cond_a

    .line 2499
    invoke-virtual {v3, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participants(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2498
    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    .line 2501
    .end local v10    # "i":I
    :cond_a
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    .line 2502
    .local v11, "p":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "onConferenceUpdate: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " removed."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "ResipVolteHandler"

    invoke-static {v13, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2503
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->participantid()J

    move-result-wide v13

    long-to-int v13, v13

    .line 2504
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->sessionId()J

    move-result-wide v14

    long-to-int v14, v14

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->status()I

    move-result v15

    invoke-direct {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getParticipantStatus(I)I

    move-result v15

    .line 2503
    invoke-virtual {v7, v12, v13, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->addUpdatedParticipantsList(Ljava/lang/String;III)V

    .line 2505
    .end local v11    # "p":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    goto :goto_7

    .line 2506
    .end local v8    # "removed":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;>;"
    :cond_b
    goto/16 :goto_a

    .end local v9    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    :cond_c
    const/4 v8, 0x2

    if-ne v6, v8, :cond_f

    .line 2507
    const-string v8, "ResipVolteHandler"

    const-string v9, "onConferenceUpdate: CONF_PARTICIPANT_UPDATED"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2508
    sget-object v9, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_PARTICIPANTS_UPDATED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 2510
    .restart local v9    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 2511
    .local v8, "updated":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;>;"
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_8
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participantsLength()I

    move-result v11

    if-ge v10, v11, :cond_d

    .line 2512
    invoke-virtual {v3, v10}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged;->participants(I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2511
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    .line 2514
    .end local v10    # "i":I
    :cond_d
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_9
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_e

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;

    .line 2515
    .restart local v11    # "p":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    new-instance v12, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    const-string v14, ""

    invoke-direct {v12, v14, v13}, Lcom/sec/ims/util/NameAddr;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    invoke-virtual {v7, v12}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setPeerAddr(Lcom/sec/ims/util/NameAddr;)V

    .line 2516
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->participantid()J

    move-result-wide v13

    long-to-int v13, v13

    .line 2517
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->sessionId()J

    move-result-wide v14

    long-to-int v14, v14

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->status()I

    move-result v15

    invoke-direct {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getParticipantStatus(I)I

    move-result v15

    .line 2516
    invoke-virtual {v7, v12, v13, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->addUpdatedParticipantsList(Ljava/lang/String;III)V

    .line 2518
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "onConferenceUpdate: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->uri()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " update id . "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2519
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;->participantid()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 2518
    const-string v13, "ResipVolteHandler"

    invoke-static {v13, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2520
    .end local v11    # "p":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;
    goto :goto_9

    .line 2521
    .end local v8    # "updated":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ConfCallChanged_/Participant;>;"
    :cond_e
    nop

    .line 2525
    :goto_a
    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setState(Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;)V

    .line 2526
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v8, v7}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2527
    return-void

    .line 2522
    .end local v9    # "state":Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    :cond_f
    const-string v8, "ResipVolteHandler"

    const-string v9, "onConferenceUpdate: unknown event. ignore."

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2523
    return-void
.end method

.method private onDedicatedBearerEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 6
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2373
    const-string v0, "ResipVolteHandler"

    const-string v1, "onDedicatedBearerEventReceived:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2374
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;

    .line 2376
    .local v0, "notiInfo":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;
    new-instance v1, Lcom/sec/internal/ims/volte2/data/DedicatedBearerEvent;

    .line 2377
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;->bearerState()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertDedicatedBearerState(I)I

    move-result v2

    .line 2378
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;->qci()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DedicatedBearerEvent;->session()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/volte2/data/DedicatedBearerEvent;-><init>(III)V

    .line 2379
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/DedicatedBearerEvent;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2380
    return-void
.end method

.method private onDialogEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 8
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2552
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;

    .line 2553
    .local v0, "de":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;
    const-string v1, ""

    .line 2554
    .local v1, "contentType":Ljava/lang/String;
    const-string v2, ""

    .line 2555
    .local v2, "dialogXml":Ljava/lang/String;
    const/4 v3, 0x0

    .line 2557
    .local v3, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-eqz v0, :cond_2

    .line 2558
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;->additionalContents()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v4

    .line 2559
    .local v4, "ac":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 2560
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->mimeType()Ljava/lang/String;

    move-result-object v1

    .line 2563
    :cond_0
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 2564
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;->contents()Ljava/lang/String;

    move-result-object v2

    .line 2567
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogEvent;->handle()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v3

    .line 2570
    .end local v4    # "ac":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;
    :cond_2
    const-string v4, "ResipVolteHandler"

    if-nez v3, :cond_3

    .line 2571
    const-string v5, "ignore dialog event UA is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2572
    return-void

    .line 2575
    :cond_3
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v5

    .line 2577
    .local v5, "reg":Lcom/sec/ims/ImsRegistration;
    if-nez v5, :cond_4

    .line 2578
    const-string v6, "ignore dialog event without registration"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2579
    return-void

    .line 2582
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onDialogEventReceived: has AdditionalContents of type "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2583
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " bytes)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2582
    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2585
    const-string v6, "application/dialog-info+xml"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 2586
    const-string v6, "onDialogEventReceived: contentType mismatch!"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2587
    return-void

    .line 2592
    :cond_5
    :try_start_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_6

    .line 2593
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->getInstance()Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    move-result-object v6

    .line 2594
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v7

    .line 2593
    invoke-virtual {v6, v2, v7}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->parseDialogInfoXml(Ljava/lang/String;I)Lcom/sec/ims/DialogEvent;

    move-result-object v4

    .local v4, "deParsed":Lcom/sec/ims/DialogEvent;
    goto :goto_0

    .line 2596
    .end local v4    # "deParsed":Lcom/sec/ims/DialogEvent;
    :cond_6
    invoke-static {}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->getInstance()Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    move-result-object v6

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->parseDialogInfoXml(Ljava/lang/String;)Lcom/sec/ims/DialogEvent;

    move-result-object v4
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2601
    .restart local v4    # "deParsed":Lcom/sec/ims/DialogEvent;
    :goto_0
    nop

    .line 2603
    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getHandle()I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/sec/ims/DialogEvent;->setRegId(I)V

    .line 2604
    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v6

    invoke-virtual {v4, v6}, Lcom/sec/ims/DialogEvent;->setPhoneId(I)V

    .line 2606
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2607
    return-void

    .line 2598
    .end local v4    # "deParsed":Lcom/sec/ims/DialogEvent;
    :catch_0
    move-exception v6

    .line 2599
    .local v6, "e":Ljavax/xml/xpath/XPathExpressionException;
    const-string v7, "failed to parse dialog xml!"

    invoke-static {v4, v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2600
    return-void
.end method

.method private onDialogSubscribeStatusReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 8
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2610
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;

    .line 2612
    .local v0, "dss":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;->handle()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 2614
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const-string v2, "ResipVolteHandler"

    if-nez v1, :cond_0

    .line 2615
    const-string v3, "ignore dialog subscribe status UA is null"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2616
    return-void

    .line 2619
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 2621
    .local v3, "reg":Lcom/sec/ims/ImsRegistration;
    if-nez v3, :cond_1

    .line 2622
    const-string v4, "ignore dialog subscribe status without registration"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2623
    return-void

    .line 2626
    :cond_1
    new-instance v4, Lcom/sec/internal/ims/volte2/data/DialogSubscribeStatus;

    .line 2627
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v5

    .line 2628
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;->statusCode()J

    move-result-wide v6

    long-to-int v6, v6

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DialogSubscribeStatus;->reasonPhrase()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v5, v6, v7}, Lcom/sec/internal/ims/volte2/data/DialogSubscribeStatus;-><init>(IILjava/lang/String;)V

    .line 2630
    .local v4, "dssNoti":Lcom/sec/internal/ims/volte2/data/DialogSubscribeStatus;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDialogSubscribeStatusReceived: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2632
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2633
    return-void
.end method

.method private onDtmfInfo(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 7
    .param p1, "event"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2641
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;

    .line 2642
    .local v0, "dtmfEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;
    new-instance v1, Lcom/sec/internal/ims/volte2/data/DtmfInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->event()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->volume()J

    move-result-wide v3

    long-to-int v3, v3

    .line 2643
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->duration()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/DTMFDataEvent;->endbit()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/data/DtmfInfo;-><init>(IIII)V

    .line 2644
    .local v1, "dtmfInfo":Lcom/sec/internal/ims/volte2/data/DtmfInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDtmfEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2645
    return-void
.end method

.method private onHoldResumeResponse(Lcom/sec/internal/ims/util/AsyncResult;Z)V
    .locals 6
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;
    .param p2, "isHold"    # Z

    .line 1996
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 1998
    .local v0, "cr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->session()I

    move-result v1

    .line 1999
    .local v1, "sessionId":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v2

    .line 2000
    .local v2, "success":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->reason()I

    move-result v3

    .line 2002
    .local v3, "reason":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onHoldResumeResponse: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    const-string v5, "hold"

    goto :goto_0

    :cond_0
    const-string/jumbo v5, "resume"

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " session="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " success="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " reason="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "ResipVolteHandler"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2025
    return-void
.end method

.method private onInfoResponse(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 6
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2028
    new-instance v0, Lcom/sec/internal/ims/volte2/data/UssdEvent;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/UssdEvent;-><init>()V

    .line 2029
    .local v0, "ussdRsp":Lcom/sec/internal/ims/volte2/data/UssdEvent;
    iget-object v1, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;

    .line 2030
    .local v1, "gr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->result()I

    move-result v2

    .line 2032
    .local v2, "success":I
    if-nez v2, :cond_0

    .line 2033
    sget-object v3, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_RESPONSE:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setState(Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;)V

    goto :goto_0

    .line 2035
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;->USSD_ERROR:Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setState(Lcom/sec/internal/ims/volte2/data/UssdEvent$USSD_STATE;)V

    .line 2038
    :goto_0
    new-instance v3, Lcom/sec/ims/util/SipError;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->sipError()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/GeneralResponse;->errorStr()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/volte2/data/UssdEvent;->setErrorCode(Lcom/sec/ims/util/SipError;)V

    .line 2039
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mUssdEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2040
    return-void
.end method

.method private onMakeCallResponse(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 9
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 1965
    const-string v0, "ResipVolteHandler"

    const-string v1, "onMakeCallResponse:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1967
    iget-object v1, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 1969
    .local v1, "cr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->session()I

    move-result v2

    .line 1970
    .local v2, "sessionId":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v3

    .line 1971
    .local v3, "success":I
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->reason()I

    move-result v4

    .line 1973
    .local v4, "reason":I
    iget-object v5, p1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    .line 1975
    .local v5, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onMakeCallResponse: nameAddr="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mPeer:Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1976
    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " session="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " success="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " reason="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1975
    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1980
    iput v2, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    .line 1981
    iput-object v1, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 1983
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->sipCallId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1984
    iget-object v0, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->sipCallId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/volte2/data/CallParams;->setSipCallId(Ljava/lang/String;)V

    .line 1986
    :cond_0
    const/4 v0, 0x1

    if-ne v3, v0, :cond_1

    .line 1987
    iget-object v0, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->stopCamera()V

    goto :goto_0

    .line 1989
    :cond_1
    invoke-direct {p0, v2, v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->addCall(ILcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)V

    .line 1992
    :goto_0
    iget-object v0, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mLock:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1993
    return-void
.end method

.method private onModifyCall(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 12
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2196
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;

    .line 2197
    .local v0, "modifyData":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;->session()J

    move-result-wide v1

    long-to-int v1, v1

    .line 2198
    .local v1, "sessionId":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;->oldType()J

    move-result-wide v2

    long-to-int v2, v2

    .line 2199
    .local v2, "oldCallType":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;->newType()J

    move-result-wide v3

    long-to-int v3, v3

    .line 2200
    .local v3, "newCallType":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ModifyCallData;->isSdToSdPull()Z

    move-result v4

    .line 2202
    .local v4, "isSdToSdPull":Z
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v5

    .line 2203
    .local v5, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    const-string v6, "ResipVolteHandler"

    if-nez v5, :cond_0

    .line 2204
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onModifyCall: unknown sessionId "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2205
    return-void

    .line 2208
    :cond_0
    iget-object v7, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 2210
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onModifyCall() session: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", oldCallType: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", newCallType: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", isSdToSdPull: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2213
    invoke-static {v2, v3}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isUpgradeCall(II)Z

    move-result v8

    const/16 v9, 0x25b

    if-eqz v8, :cond_3

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    iget-object v10, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 2214
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v10

    aget v8, v8, v10

    sget v10, Lcom/sec/ims/extensions/Extensions$TelecomManager;->TTY_MODE_OFF:I

    if-eq v8, v10, :cond_1

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    iget-object v10, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 2216
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v10

    aget v8, v8, v10

    sget v10, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-ne v8, v10, :cond_2

    :cond_1
    const/16 v8, 0x9

    .line 2218
    invoke-direct {p0, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCall(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v8

    if-eqz v8, :cond_3

    .line 2221
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Rejecting modify request since TTY call("

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    iget-object v11, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v11

    aget v10, v10, v11

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ") exists"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2222
    invoke-virtual {p0, v1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->rejectModifyCallType(II)I

    .line 2224
    return-void

    .line 2227
    :cond_3
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_4

    const/4 v8, 0x1

    if-ne v2, v8, :cond_4

    const/4 v8, 0x3

    if-ne v3, v8, :cond_4

    .line 2229
    const-string v8, "onModifyCall: ATT - RX upgrade to videoshare with recvonly -> automatically reject with audio only 200 OK"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2233
    invoke-virtual {p0, v1, v2, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->replyModifyCallType(IIII)I

    .line 2235
    return-void

    .line 2238
    :cond_4
    sget-object v8, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_5

    invoke-static {v3}, Lcom/sec/internal/ims/volte2/util/ImsCallUtil;->isOneWayVideoCall(I)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 2239
    const-string v8, "onModifyCall: RJIL - network does not support 1-way videoreject with 603"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2243
    invoke-virtual {p0, v1, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->rejectModifyCallType(II)I

    .line 2245
    return-void

    .line 2248
    :cond_5
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeBackward(I)I

    move-result v6

    iput v6, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 2250
    new-instance v6, Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    invoke-direct {v6}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;-><init>()V

    .line 2251
    .local v6, "callStateEvent":Lcom/sec/internal/ims/volte2/data/CallStateEvent;
    sget-object v8, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->MODIFY_REQUESTED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    invoke-virtual {v6, v8}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setState(Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;)V

    .line 2252
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setCallType(I)V

    .line 2253
    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setSessionID(I)V

    .line 2254
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setIsSdToSdPull(Z)V

    .line 2255
    iget-object v8, v5, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-virtual {v6, v8}, Lcom/sec/internal/ims/volte2/data/CallStateEvent;->setParams(Lcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 2256
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2257
    return-void
.end method

.method private onNewIncomingCall(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 17
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2261
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;

    .line 2262
    .local v2, "nc":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;
    const/4 v3, 0x0

    .line 2263
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->handle()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v4

    .line 2265
    .local v4, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const-string v5, "ResipVolteHandler"

    if-nez v4, :cond_0

    .line 2266
    const-string v6, "onNewIncomingCall: UserAgent not found."

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2267
    return-void

    .line 2270
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->peeruri()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 2271
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->peeruri()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 2274
    :cond_1
    new-instance v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    new-instance v7, Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->displayName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8, v3}, Lcom/sec/ims/util/NameAddr;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    invoke-direct {v6, v4, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/NameAddr;)V

    .line 2275
    .local v6, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->session()J

    move-result-wide v7

    long-to-int v7, v7

    iput v7, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    .line 2276
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->callType()I

    move-result v7

    iput v7, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 2278
    new-instance v7, Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-direct {v7}, Lcom/sec/internal/ims/volte2/data/CallParams;-><init>()V

    .line 2280
    .local v7, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->referredBy()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 2281
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->referredBy()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setReferredBy(Ljava/lang/String;)V

    .line 2283
    :cond_2
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->sipCallId()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3

    .line 2284
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->sipCallId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setSipCallId(Ljava/lang/String;)V

    .line 2286
    :cond_3
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->rawSipmsg()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 2287
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->rawSipmsg()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setSipInviteMsg(Ljava/lang/String;)V

    .line 2289
    :cond_4
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->terminatingId()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 2290
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->terminatingId()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setTerminatingId(Lcom/sec/ims/util/ImsUri;)V

    .line 2292
    :cond_5
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->numberPlus()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 2293
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->numberPlus()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setNumberPlus(Ljava/lang/String;)V

    .line 2295
    :cond_6
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->replaces()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 2296
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->replaces()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setReplaces(Ljava/lang/String;)V

    .line 2298
    :cond_7
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->photoRing()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_8

    .line 2299
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->photoRing()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setPhotoRing(Ljava/lang/String;)V

    .line 2301
    :cond_8
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->alertInfo()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9

    .line 2302
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->alertInfo()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAlertInfo(Ljava/lang/String;)V

    .line 2304
    :cond_9
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->historyInfo()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_a

    .line 2305
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->historyInfo()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setHistoryInfo(Ljava/lang/String;)V

    .line 2308
    :cond_a
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->verstat()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_b

    .line 2309
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->verstat()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setVerstat(Ljava/lang/String;)V

    .line 2311
    :cond_b
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->cmcDeviceId()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_c

    .line 2312
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->cmcDeviceId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/volte2/data/CallParams;->setCmcDeviceId(Ljava/lang/String;)V

    .line 2315
    :cond_c
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->composerData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;

    move-result-object v8

    if-eqz v8, :cond_12

    .line 2316
    const-string v8, "onNewIncomingCall: has composer data"

    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2317
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/IncomingCall;->composerData()Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;

    move-result-object v8

    .line 2318
    .local v8, "cd":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;
    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    .line 2319
    .local v9, "cBundle":Landroid/os/Bundle;
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->image()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_d

    .line 2320
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->image()Ljava/lang/String;

    move-result-object v10

    const-string v11, "image"

    invoke-virtual {v9, v11, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2323
    :cond_d
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->subject()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_e

    .line 2324
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->subject()Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v11, "subject"

    invoke-virtual {v9, v11, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2327
    :cond_e
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->latitude()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_f

    .line 2328
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->latitude()Ljava/lang/String;

    move-result-object v10

    const-string v11, "latitude"

    invoke-virtual {v9, v11, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2331
    :cond_f
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->longitude()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_10

    .line 2332
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->longitude()Ljava/lang/String;

    move-result-object v10

    const-string v11, "longitude"

    invoke-virtual {v9, v11, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2335
    :cond_10
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->radius()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_11

    .line 2336
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->radius()Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v11, "radius"

    invoke-virtual {v9, v11, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2338
    :cond_11
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;->importance()Z

    move-result v10

    const-string v11, "importance"

    invoke-virtual {v9, v11, v10}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2339
    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/volte2/data/CallParams;->setComposerData(Landroid/os/Bundle;)V

    .line 2342
    .end local v8    # "cd":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/ComposerData;
    .end local v9    # "cBundle":Landroid/os/Bundle;
    :cond_12
    iput-object v7, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    .line 2344
    iget v8, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->addCall(ILcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;)V

    .line 2345
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onNewIncomingCall: sessionId "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " peer "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mPeer:Lcom/sec/ims/util/NameAddr;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2346
    invoke-static {v9}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2345
    invoke-static {v5, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2348
    new-instance v8, Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v10

    iget v11, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    iget v9, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 2349
    invoke-direct {v0, v9}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v12

    iget-object v13, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mPeer:Lcom/sec/ims/util/NameAddr;

    const/4 v14, 0x1

    const/4 v15, 0x0

    iget-object v9, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    move-object/from16 v16, v9

    move-object v9, v8

    invoke-direct/range {v9 .. v16}, Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;-><init>(Lcom/sec/ims/ImsRegistration;IILcom/sec/ims/util/NameAddr;ZZLcom/sec/internal/ims/volte2/data/CallParams;)V

    .line 2352
    .local v8, "incomingCallEvent":Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "notifyIncomingCall() pre Alerting session: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", callType: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2355
    iget-object v5, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mIncomingCallEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2357
    return-void
.end method

.method private onReferReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 6
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2530
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;

    .line 2533
    .local v0, "rr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;->handle()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v1

    .line 2534
    .local v1, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v1, :cond_0

    .line 2535
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReferReceived: unknown handle "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;->handle()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipVolteHandler"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2536
    return-void

    .line 2539
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferReceived;->session()J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/UserAgent;->acceptCallTranfer(IZILjava/lang/String;)V

    .line 2540
    return-void
.end method

.method private onReferStatus(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 6
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2543
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;

    .line 2545
    .local v0, "rr":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReferStatus: session "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2546
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;->session()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " respCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;->statusCode()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2545
    const-string v2, "ResipVolteHandler"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2548
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v2, Lcom/sec/internal/ims/volte2/data/ReferStatus;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;->session()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/ReferStatus;->statusCode()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/volte2/data/ReferStatus;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2549
    return-void
.end method

.method private onRrcConnectionEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 4
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2393
    const-string v0, "ResipVolteHandler"

    const-string v1, "onRrcConnectionEventReceived:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2395
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;

    .line 2397
    .local v0, "rrcEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;->event()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 2398
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v2, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;

    sget-object v3, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->REJECTED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;-><init>(Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    goto :goto_0

    .line 2400
    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RrcConnectionEvent;->event()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 2401
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v2, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;

    sget-object v3, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;->TIMER_EXPIRED:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;-><init>(Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;)V

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2404
    :cond_1
    :goto_0
    return-void
.end method

.method private onRtpLossRateNoti(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 7
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2384
    const-string v0, "ResipVolteHandler"

    const-string v1, "onRtpLossRateNoti:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2385
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;

    .line 2387
    .local v0, "noti":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;
    new-instance v1, Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;->interval()J

    move-result-wide v2

    long-to-int v2, v2

    .line 2388
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;->lossrate()F

    move-result v3

    float-to-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;->jitter()F

    move-result v4

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/RtpLossRateNoti;->notification()J

    move-result-wide v5

    long-to-int v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;-><init>(IFFI)V

    .line 2389
    .local v1, "event":Lcom/sec/internal/ims/volte2/data/RtpLossRateNoti;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2390
    return-void
.end method

.method private onTextInfo(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 5
    .param p1, "event"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2648
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;

    .line 2649
    .local v0, "textEvent":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;
    new-instance v1, Lcom/sec/internal/ims/volte2/data/TextInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;->text()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/TextDataEvent;->len()J

    move-result-wide v3

    long-to-int v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Lcom/sec/internal/ims/volte2/data/TextInfo;-><init>(ILjava/lang/String;I)V

    .line 2650
    .local v1, "texInfo":Lcom/sec/internal/ims/volte2/data/TextInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTextEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2651
    return-void
.end method

.method private onUpdateAudioInterfaceResponse(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 2
    .param p1, "result"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2044
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "onUpdateAudioInterfaceResponse:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2046
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CountDownLatch;

    .line 2047
    .local v0, "lock":Ljava/util/concurrent/CountDownLatch;
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 2048
    return-void
.end method

.method private removeCall(I)V
    .locals 4
    .param p1, "sessionId"    # I

    .line 2788
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    monitor-enter v0

    .line 2789
    :try_start_0
    const-string v1, "ResipVolteHandler"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Remove Call "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2790
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallList:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 2791
    monitor-exit v0

    .line 2792
    return-void

    .line 2791
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private sendSIPMSGInfo(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V
    .locals 5
    .param p1, "noti"    # Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    .line 2950
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;->noti(Lcom/google/flatbuffers/Table;)Lcom/google/flatbuffers/Table;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;

    .line 2951
    .local v0, "sip":Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->sipMessage()Ljava/lang/String;

    move-result-object v1

    .line 2952
    .local v1, "message":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 2954
    :cond_0
    const/4 v2, 0x0

    .line 2955
    .local v2, "isRequest":Z
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify_/SipMessage;->direction()I

    move-result v3

    if-nez v3, :cond_1

    .line 2956
    const/4 v2, 0x1

    .line 2958
    :cond_1
    new-instance v3, Lcom/sec/internal/ims/volte2/data/SIPDataEvent;

    invoke-direct {v3, v1, v2}, Lcom/sec/internal/ims/volte2/data/SIPDataEvent;-><init>(Ljava/lang/String;Z)V

    .line 2959
    .local v3, "curSip":Lcom/sec/internal/ims/volte2/data/SIPDataEvent;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mSIPMSGNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2960
    return-void
.end method

.method private startNWayConferenceCall(Lcom/sec/internal/ims/imsservice/UserAgent;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/HashMap;)I
    .locals 23
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "confUri"    # Ljava/lang/String;
    .param p3, "origUri"    # Ljava/lang/String;
    .param p4, "session1"    # I
    .param p5, "session2"    # I
    .param p6, "callType"    # I
    .param p7, "confSubscribe"    # Ljava/lang/String;
    .param p8, "subscribeDialogType"    # Ljava/lang/String;
    .param p9, "referUriType"    # Ljava/lang/String;
    .param p10, "removeReferUriType"    # Ljava/lang/String;
    .param p11, "referUriAsserted"    # Ljava/lang/String;
    .param p12, "useAnonymousUpdate"    # Ljava/lang/String;
    .param p13, "supportPrematureEnd"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/UserAgent;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "III",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 968
    .local p14, "extraHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move/from16 v15, p4

    invoke-direct {v1, v15}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v17

    .line 969
    .local v17, "fgCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    move/from16 v14, p5

    invoke-direct {v1, v14}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v18

    .line 971
    .local v18, "bgCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    const/16 v19, -0x1

    if-eqz v17, :cond_3

    if-nez v18, :cond_0

    goto/16 :goto_1

    .line 975
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    invoke-static/range {p2 .. p2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    const-string v3, ""

    move-object/from16 v13, p1

    invoke-direct {v0, v13, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    move-object v12, v0

    .line 976
    .local v12, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    move/from16 v11, p6

    invoke-direct {v1, v11}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v10

    .line 977
    .local v10, "type":I
    iput v10, v12, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 978
    const/4 v0, 0x1

    iput-boolean v0, v12, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    .line 979
    new-instance v2, Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-direct {v2}, Lcom/sec/internal/ims/volte2/data/CallParams;-><init>()V

    move-object v9, v2

    .line 981
    .local v9, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    iput-object v9, v12, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    .line 982
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object v8, v2

    .line 983
    .local v8, "lock":Ljava/util/concurrent/CountDownLatch;
    iput-object v8, v12, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mLock:Ljava/util/concurrent/CountDownLatch;

    .line 985
    const/4 v0, 0x3

    .line 987
    invoke-virtual {v1, v0, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v16

    .line 985
    move-object/from16 v2, p1

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p2

    move v6, v10

    move-object/from16 v7, p7

    move-object v1, v8

    .end local v8    # "lock":Ljava/util/concurrent/CountDownLatch;
    .local v1, "lock":Ljava/util/concurrent/CountDownLatch;
    move-object/from16 v8, p8

    move-object/from16 v20, v9

    .end local v9    # "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    .local v20, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    move-object/from16 v9, p3

    move/from16 v21, v10

    .end local v10    # "type":I
    .local v21, "type":I
    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v22, v12

    .end local v12    # "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v22, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v14, p13

    move-object/from16 v15, p14

    invoke-virtual/range {v2 .. v16}, Lcom/sec/internal/ims/imsservice/UserAgent;->mergeCall(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/HashMap;Landroid/os/Message;)V

    .line 989
    const-wide/16 v2, 0x7530

    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    const-string v2, "ResipVolteHandler"

    if-nez v0, :cond_1

    .line 990
    :try_start_1
    const-string/jumbo v0, "startNWayConferenceCall: timeout."

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 991
    return v19

    .line 993
    :catch_0
    move-exception v0

    move-object/from16 v3, v22

    goto :goto_0

    .line 995
    :cond_1
    nop

    .line 997
    move-object/from16 v3, v22

    .end local v22    # "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v3, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    iget-object v0, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    if-eqz v0, :cond_2

    iget-object v0, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 998
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v0

    if-eqz v0, :cond_2

    .line 999
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "startNWayConferenceCall: call failed. reason "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 1001
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->reason()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 999
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1002
    return v19

    .line 1005
    :cond_2
    iget v0, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    return v0

    .line 993
    .end local v3    # "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .restart local v22    # "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :catch_1
    move-exception v0

    move-object/from16 v3, v22

    .line 994
    .end local v22    # "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v0, "e":Ljava/lang/InterruptedException;
    .restart local v3    # "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :goto_0
    return v19

    .line 972
    .end local v0    # "e":Ljava/lang/InterruptedException;
    .end local v1    # "lock":Ljava/util/concurrent/CountDownLatch;
    .end local v3    # "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .end local v20    # "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    .end local v21    # "type":I
    :cond_3
    :goto_1
    return v19
.end method

.method private startNWayConferenceCall(Lcom/sec/internal/ims/imsservice/UserAgent;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/HashMap;)I
    .locals 20
    .param p1, "ua"    # Lcom/sec/internal/ims/imsservice/UserAgent;
    .param p2, "confUri"    # Ljava/lang/String;
    .param p3, "origUri"    # Ljava/lang/String;
    .param p5, "callType"    # I
    .param p6, "confSubscribe"    # Ljava/lang/String;
    .param p7, "subscribeDialogType"    # Ljava/lang/String;
    .param p8, "referUriType"    # Ljava/lang/String;
    .param p9, "removeReferUriType"    # Ljava/lang/String;
    .param p10, "referUriAsserted"    # Ljava/lang/String;
    .param p11, "useAnonymousUpdate"    # Ljava/lang/String;
    .param p12, "supportPrematureEnd"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/UserAgent;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 1015
    .local p4, "participants":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p13, "extraHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p0

    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    invoke-static/range {p2 .. p2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    const-string v3, ""

    move-object/from16 v15, p1

    invoke-direct {v0, v15, v2, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    move-object v2, v0

    .line 1016
    .local v2, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    move/from16 v3, p5

    invoke-direct {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v14

    .line 1017
    .local v14, "type":I
    iput v14, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 1018
    const/4 v0, 0x1

    iput-boolean v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->isConference:Z

    .line 1019
    new-instance v4, Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-direct {v4}, Lcom/sec/internal/ims/volte2/data/CallParams;-><init>()V

    move-object v13, v4

    .line 1021
    .local v13, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    iput-object v13, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    .line 1022
    new-instance v4, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v4, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object v12, v4

    .line 1023
    .local v12, "lock":Ljava/util/concurrent/CountDownLatch;
    iput-object v12, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mLock:Ljava/util/concurrent/CountDownLatch;

    .line 1024
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v11, p4

    invoke-interface {v11, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, [Ljava/lang/String;

    .line 1025
    .local v17, "list":[Ljava/lang/String;
    nop

    .line 1027
    const/4 v0, 0x3

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v16

    .line 1025
    move-object/from16 v4, p1

    move-object/from16 v5, v17

    move-object/from16 v6, p2

    move v7, v14

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p3

    move-object/from16 v11, p8

    move-object v1, v12

    .end local v12    # "lock":Ljava/util/concurrent/CountDownLatch;
    .local v1, "lock":Ljava/util/concurrent/CountDownLatch;
    move-object/from16 v12, p9

    move-object/from16 v18, v13

    .end local v13    # "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    .local v18, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    move-object/from16 v13, p10

    move/from16 v19, v14

    .end local v14    # "type":I
    .local v19, "type":I
    move-object/from16 v14, p11

    move/from16 v15, p12

    invoke-virtual/range {v4 .. v16}, Lcom/sec/internal/ims/imsservice/UserAgent;->conference([Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Message;)V

    .line 1029
    const-wide/16 v4, 0x7530

    const/4 v6, -0x1

    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v4, v5, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "ResipVolteHandler"

    if-nez v0, :cond_0

    .line 1030
    :try_start_1
    const-string/jumbo v0, "startNWayConferenceCall: timeout."

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1031
    return v6

    .line 1035
    :cond_0
    nop

    .line 1037
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 1038
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v0

    if-eqz v0, :cond_1

    .line 1039
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "startNWayConferenceCall: call failed. reason "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 1041
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->reason()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1039
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    return v6

    .line 1045
    :cond_1
    iget v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    return v0

    .line 1033
    :catch_0
    move-exception v0

    .line 1034
    .local v0, "e":Ljava/lang/InterruptedException;
    return v6
.end method


# virtual methods
.method public DeleteTcpSocket(II)I
    .locals 3
    .param p1, "sessionId"    # I
    .param p2, "callType"    # I

    .line 718
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeleteTcpSocket: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " callType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 721
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 722
    const-string v2, "DeleteTcpSocket: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    const/4 v1, -0x1

    return v1

    .line 726
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    .line 727
    const/4 v1, 0x0

    return v1
.end method

.method public HandleCmcCsfb(I)I
    .locals 3
    .param p1, "sessionId"    # I

    .line 1494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HandleCmcCsfb(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1495
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1496
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1497
    const-string v2, "HandleCmcCsfb(): session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1498
    const/4 v1, -0x1

    return v1

    .line 1500
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->HandleCmcCsfb(I)V

    .line 1501
    const/4 v1, 0x0

    return v1
.end method

.method public addParticipantToNWayConferenceCall(II)I
    .locals 4
    .param p1, "confCallSessionId"    # I
    .param p2, "participantId"    # I

    .line 1050
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addParticipantToNWayConferenceCall ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") participantId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1053
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1054
    .local v0, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1055
    const-string v2, "No conference session to add a participant"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1056
    const/4 v1, -0x1

    return v1

    .line 1059
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v2, 0x0

    const-string v3, ""

    invoke-virtual {v1, p1, v2, p2, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateConfCall(IIILjava/lang/String;)V

    .line 1060
    return v2
.end method

.method public addParticipantToNWayConferenceCall(ILjava/lang/String;)I
    .locals 4
    .param p1, "confCallSessionId"    # I
    .param p2, "participant"    # Ljava/lang/String;

    .line 1080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addParticipantToNWayConferenceCall ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") participant "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1084
    .local v0, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    const/4 v2, -0x1

    if-nez v0, :cond_0

    .line 1085
    const-string v3, "No conference session to add a participant"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1086
    return v2

    .line 1089
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v3, 0x0

    invoke-virtual {v1, p1, v3, v2, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateConfCall(IIILjava/lang/String;)V

    .line 1090
    return v3
.end method

.method public addUserForConferenceCall(ILcom/sec/internal/ims/volte2/data/ConfCallSetupData;Z)I
    .locals 27
    .param p1, "sessionId"    # I
    .param p2, "data"    # Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;
    .param p3, "create"    # Z

    .line 1180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addUserForConferenceCall: sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, p2

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " create "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, p3

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ResipVolteHandler"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1184
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    const/4 v3, -0x1

    if-nez v0, :cond_0

    .line 1185
    const-string v4, "addUserForConferenceCall: session not found."

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1186
    return v3

    .line 1189
    :cond_0
    iget-object v13, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    .line 1191
    .local v13, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getConferenceUri()Ljava/lang/String;

    move-result-object v16

    .line 1192
    .local v16, "confUri":Ljava/lang/String;
    if-nez v16, :cond_1

    .line 1193
    const-string v4, "addUserForConferenceCall: conference server uri is not configured."

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1194
    return v3

    .line 1197
    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->isSubscriptionEnabled()Ljava/lang/String;

    move-result-object v17

    .line 1198
    .local v17, "confSubscribe":Ljava/lang/String;
    if-nez v17, :cond_2

    .line 1199
    const-string v4, "addUserForConferenceCall: confSubscribe no global xml file"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1200
    return v3

    .line 1203
    :cond_2
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getSubscribeDialogType()Ljava/lang/String;

    move-result-object v18

    .line 1204
    .local v18, "subscribeDialogType":Ljava/lang/String;
    if-nez v18, :cond_3

    .line 1205
    const-string v4, "addUserForConferenceCall: subscribeDialogType no global xml file"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1206
    return v3

    .line 1209
    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getReferUriType()Ljava/lang/String;

    move-result-object v19

    .line 1210
    .local v19, "referUriType":Ljava/lang/String;
    if-nez v19, :cond_4

    .line 1211
    const-string v4, "addUserForConferenceCall: referUriType no global xml file"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    return v3

    .line 1215
    :cond_4
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getRemoveReferUriType()Ljava/lang/String;

    move-result-object v20

    .line 1216
    .local v20, "removeReferUriType":Ljava/lang/String;
    if-nez v20, :cond_5

    .line 1217
    const-string/jumbo v4, "startNWayConferenceCall: removeReferUriType no global xml file"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1218
    return v3

    .line 1221
    :cond_5
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getReferUriAsserted()Ljava/lang/String;

    move-result-object v21

    .line 1222
    .local v21, "referUriAsserted":Ljava/lang/String;
    if-nez v21, :cond_6

    .line 1223
    const-string v4, "addUserForConferenceCall: referUriAsserted no global xml file"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1224
    return v3

    .line 1227
    :cond_6
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getUseAnonymousUpdate()Ljava/lang/String;

    move-result-object v22

    .line 1228
    .local v22, "useAnonymousUpdate":Ljava/lang/String;
    if-nez v22, :cond_7

    .line 1229
    const-string v4, "addUserForConferenceCall: useAnonymousUpdate no global xml file"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1230
    return v3

    .line 1233
    :cond_7
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getSupportPrematureEnd()Z

    move-result v23

    .line 1235
    .local v23, "supportPrematureEnd":Z
    const/4 v2, 0x0

    .line 1236
    .local v2, "origUri":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 1237
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v24, v2

    goto :goto_0

    .line 1236
    :cond_8
    move-object/from16 v24, v2

    .line 1240
    .end local v2    # "origUri":Ljava/lang/String;
    .local v24, "origUri":Ljava/lang/String;
    :goto_0
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getCallType()I

    move-result v2

    move-object/from16 v12, p0

    invoke-direct {v12, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v25

    .line 1241
    .local v25, "type":I
    nop

    .line 1242
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getParticipants()Ljava/util/List;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getParticipants()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, [Ljava/lang/String;

    .line 1241
    move-object v2, v13

    move-object/from16 v4, v16

    move/from16 v5, v25

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    move/from16 v8, p1

    move-object/from16 v9, v24

    move-object/from16 v10, v19

    move-object/from16 v11, v20

    move-object/from16 v12, v21

    move-object/from16 v26, v13

    .end local v13    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v26, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    move-object/from16 v13, v22

    move/from16 v14, v23

    invoke-virtual/range {v2 .. v14}, Lcom/sec/internal/ims/imsservice/UserAgent;->extendToConfCall([Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1245
    const/4 v2, 0x0

    return v2
.end method

.method public answerCallWithCallType(II)I
    .locals 2
    .param p1, "sessionId"    # I
    .param p2, "callType"    # I

    .line 796
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v0

    const-string v1, "0"

    invoke-direct {p0, p1, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->answerCall(IILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public answerCallWithCallType(IILjava/lang/String;)I
    .locals 1
    .param p1, "sessionId"    # I
    .param p2, "callType"    # I
    .param p3, "cmcCallTime"    # Ljava/lang/String;

    .line 801
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v0

    invoke-direct {p0, p1, v0, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->answerCall(IILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public cancelTransferCall(I)I
    .locals 4
    .param p1, "sessionId"    # I

    .line 1265
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cancelTransferCall: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1267
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1268
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1269
    const-string v2, "cancelTransferCall: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1270
    const/4 v1, -0x1

    return v1

    .line 1273
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->cancelTransferCall(ILandroid/os/Message;)V

    .line 1274
    const/4 v1, 0x0

    return v1
.end method

.method public endCall(IILcom/sec/internal/ims/util/SipReason;)I
    .locals 9
    .param p1, "sessionId"    # I
    .param p2, "callType"    # I
    .param p3, "reason"    # Lcom/sec/internal/ims/util/SipReason;

    .line 732
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "endCall: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " callType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " reason "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 736
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 737
    const-string v2, "endCall: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    const/4 v1, -0x1

    return v1

    .line 740
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 741
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    if-eqz p3, :cond_b

    .line 742
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "endCall: reason : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v3

    const-string v4, "deleteTcpClientSocket() at INVITE FLUSH"

    const-string v5, "RRC CONNECTION REJECT"

    const-string v6, "INVITE FLUSH"

    const-string v7, "deleteTcpClientSocket()"

    if-eqz v3, :cond_4

    .line 744
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_2

    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v3

    const-string v8, "PS BARRING"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 745
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 746
    :cond_1
    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    .line 749
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_3

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_b

    :cond_3
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 750
    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    goto/16 :goto_2

    .line 753
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_a

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CU:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_5

    goto :goto_1

    .line 758
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_7

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v3

    if-nez v3, :cond_6

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isCdmalessEnabled(I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 759
    :cond_6
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 760
    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    goto :goto_2

    .line 763
    :cond_7
    sget-object v3, Lcom/sec/internal/ims/util/Mno;->ORANGE:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_9

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v2, v3, :cond_9

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->FET:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_8

    goto :goto_0

    .line 768
    :cond_8
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 769
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 770
    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    goto :goto_2

    .line 764
    :cond_9
    :goto_0
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SESSIONPROGRESS TIMEOUT"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 765
    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    goto :goto_2

    .line 754
    :cond_a
    :goto_1
    invoke-virtual {p3}, Lcom/sec/internal/ims/util/SipReason;->getText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SRVCC"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 755
    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->deleteTcpClientSocket()V

    .line 775
    :cond_b
    :goto_2
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    const/4 v4, 0x0

    invoke-virtual {v1, v3, p3, v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->endCall(ILcom/sec/internal/ims/util/SipReason;Landroid/os/Message;)V

    .line 776
    const/4 v1, 0x0

    return v1
.end method

.method public handleDtmf(IIIILandroid/os/Message;)I
    .locals 8
    .param p1, "sessionId"    # I
    .param p2, "code"    # I
    .param p3, "mode"    # I
    .param p4, "operation"    # I
    .param p5, "result"    # Landroid/os/Message;

    .line 839
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleDtmf: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " code "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " operation "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 843
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 844
    const-string/jumbo v2, "sendDtmf: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    const/4 v1, -0x1

    return v1

    .line 848
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->handleDtmf(IIIILandroid/os/Message;)V

    .line 849
    const/4 v1, 0x0

    return v1
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 2860
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage: evt "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2861
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    .line 2944
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    iget-object v0, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->sendSIPMSGInfo(Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Notify;)V

    goto/16 :goto_0

    .line 2912
    :pswitch_1
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onTextInfo(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2913
    goto/16 :goto_0

    .line 2908
    :pswitch_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onDtmfInfo(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2909
    goto/16 :goto_0

    .line 2900
    :pswitch_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onRrcConnectionEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2901
    goto/16 :goto_0

    .line 2896
    :pswitch_4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onDedicatedBearerEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2897
    goto/16 :goto_0

    .line 2932
    :pswitch_5
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onDialogSubscribeStatusReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2933
    goto/16 :goto_0

    .line 2940
    :pswitch_6
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onRtpLossRateNoti(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2941
    goto/16 :goto_0

    .line 2904
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onCdpnInfoReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2905
    goto :goto_0

    .line 2884
    :pswitch_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onModifyCall(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2885
    goto :goto_0

    .line 2928
    :pswitch_9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onDialogEventReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2929
    goto :goto_0

    .line 2924
    :pswitch_a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onReferStatus(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2925
    goto :goto_0

    .line 2920
    :pswitch_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onReferReceived(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2921
    goto :goto_0

    .line 2916
    :pswitch_c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onConferenceUpdate(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2917
    goto :goto_0

    .line 2892
    :pswitch_d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onNewIncomingCall(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2893
    goto :goto_0

    .line 2880
    :pswitch_e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onCallStateChange(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2881
    goto :goto_0

    .line 2936
    :pswitch_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onInfoResponse(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2937
    goto :goto_0

    .line 2876
    :pswitch_10
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onHoldResumeResponse(Lcom/sec/internal/ims/util/AsyncResult;Z)V

    .line 2877
    goto :goto_0

    .line 2872
    :pswitch_11
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onHoldResumeResponse(Lcom/sec/internal/ims/util/AsyncResult;Z)V

    .line 2873
    goto :goto_0

    .line 2869
    :pswitch_12
    goto :goto_0

    .line 2865
    :pswitch_13
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->onMakeCallResponse(Lcom/sec/internal/ims/util/AsyncResult;)V

    .line 2866
    goto :goto_0

    .line 2888
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->notifyResult(Ljava/lang/Object;)V

    .line 2889
    nop

    .line 2947
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_13
        :pswitch_12
        :pswitch_13
        :pswitch_11
        :pswitch_10
        :pswitch_13
        :pswitch_f
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x64
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public holdCall(I)I
    .locals 5
    .param p1, "sessionId"    # I

    .line 854
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "holdCall: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 856
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 857
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 858
    const-string v2, "holdCall: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->dumpCall()V

    .line 860
    const/4 v1, -0x1

    return v1

    .line 864
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->setIndicationFlag(I)V

    .line 865
    const v1, 0x30000003

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HoldCall,"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 866
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->holdCall(ILandroid/os/Message;)V

    .line 867
    return v2
.end method

.method public init()V
    .locals 4

    .line 359
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/handler/VolteHandler;->init()V

    .line 360
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->getInstance()Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    .line 362
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/4 v1, 0x0

    const/16 v2, 0x65

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerNewIncomingCallEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 363
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x64

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerCallStatusEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 364
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x6a

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerModifyCallEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 365
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x66

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerConferenceUpdateEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 366
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x67

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerReferReceivedEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 367
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x68

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerReferStatusEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 368
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x69

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerDialogEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 369
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x6d

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerDialogSubscribeStatus(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 370
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x6b

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerCdpnInfoEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 371
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x6e

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerDedicatedBearerEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 372
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x6f

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerForRrcConnectionEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 373
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x6c

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerRtpLossRateNoti(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 374
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x70

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerDtmfEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 375
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x71

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerTextEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 376
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    const/16 v2, 0x72

    invoke-virtual {v0, p0, v2, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->registerSIPMSGEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 378
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 379
    .local v0, "simmanagers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 380
    .local v1, "phoneCount":I
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    .line 381
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRttMode:[I

    .line 382
    new-array v2, v1, [Z

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAutomaticMode:[Z

    .line 383
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    sget v3, Lcom/sec/ims/extensions/Extensions$TelecomManager;->TTY_MODE_OFF:I

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([II)V

    .line 384
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRttMode:[I

    sget v3, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE_OFF:I

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([II)V

    .line 385
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAutomaticMode:[Z

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/util/Arrays;->fill([ZZ)V

    .line 387
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "AudioInterfaceThread"

    invoke-direct {v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAudioInterfaceThread:Landroid/os/HandlerThread;

    .line 388
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAudioInterfaceThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 389
    new-instance v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAudioInterfaceThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;-><init>(Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAudioInterfaceHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;

    .line 390
    return-void
.end method

.method public makeCall(ILcom/sec/internal/ims/volte2/data/CallSetupData;Ljava/util/HashMap;I)I
    .locals 36
    .param p1, "regId"    # I
    .param p2, "data"    # Lcom/sec/internal/ims/volte2/data/CallSetupData;
    .param p4, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/sec/internal/ims/volte2/data/CallSetupData;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;I)I"
        }
    .end annotation

    .line 609
    .local p3, "additionalSipHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "makeCall: regId="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " additionalSipHeaders="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v15, "ResipVolteHandler"

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getDestinationUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    .line 613
    .local v14, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getCallType()I

    move-result v12

    .line 615
    .local v12, "type":I
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->isEmergency()Z

    move-result v22

    .line 616
    .local v22, "isEmergency":Z
    const/4 v0, 0x0

    const/4 v6, 0x1

    const/16 v7, 0xc

    if-ne v12, v7, :cond_0

    move v7, v6

    goto :goto_0

    :cond_0
    move v7, v0

    :goto_0
    move/from16 v23, v7

    .line 618
    .local v23, "isUssd":Z
    const/4 v7, 0x0

    .line 620
    .local v7, "origUri":Ljava/lang/String;
    if-eqz v22, :cond_1

    if-gez v2, :cond_1

    .line 621
    const-string v8, "makeCall: using emergency UA."

    invoke-static {v15, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getEmergencyUa(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v8

    move-object v11, v8

    .local v8, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    goto :goto_1

    .line 624
    .end local v8    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :cond_1
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUaByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v8

    move-object v11, v8

    .line 627
    .local v11, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    :goto_1
    const-string v10, ","

    const v9, 0x30000001

    const/4 v8, -0x1

    if-nez v11, :cond_3

    .line 628
    const-string v13, "makeCall: UserAgent not found."

    invoke-static {v15, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 629
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getIsDnsQueryInprogress(I)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 630
    const-string v13, "Currently DNS query gets stuck. Reset imsservice!!!"

    invoke-static {v15, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 631
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ",Currently DNS query gets stuck. Reset imsservice!!!"

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;Z)V

    .line 633
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 635
    :cond_2
    return v8

    .line 638
    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    if-eqz v13, :cond_4

    .line 639
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v24, v7

    goto :goto_2

    .line 638
    :cond_4
    move-object/from16 v24, v7

    .line 642
    .end local v7    # "origUri":Ljava/lang/String;
    .local v24, "origUri":Ljava/lang/String;
    :goto_2
    new-instance v7, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v7, v6}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 643
    .local v7, "lock":Ljava/util/concurrent/CountDownLatch;
    new-instance v13, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getDialingNumber()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v13, v11, v14, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    move-object v8, v13

    .line 644
    .local v8, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    invoke-direct {v1, v12}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v13

    iput v13, v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 645
    new-instance v13, Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-direct {v13}, Lcom/sec/internal/ims/volte2/data/CallParams;-><init>()V

    .line 647
    .local v13, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/sec/ims/settings/ImsProfile;->getAudioCodec()Ljava/lang/String;

    move-result-object v6

    .line 648
    .local v6, "audioCodec":Ljava/lang/String;
    iget-object v9, v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v9

    .line 650
    .local v9, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v9, v0, :cond_5

    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DOCOMO:Lcom/sec/internal/ims/util/Mno;

    if-ne v9, v0, :cond_a

    :cond_5
    const-string v0, "EVS"

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 651
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getEvsBandwidthSend()Ljava/lang/String;

    move-result-object v0

    .line 652
    .local v0, "send_evs_bandwidth":Ljava/lang/String;
    const-string v2, "fb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 653
    const-string v2, "EVS-FB"

    invoke-virtual {v13, v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    goto :goto_3

    .line 654
    :cond_6
    const-string/jumbo v2, "swb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 655
    const-string v2, "EVS-SWB"

    invoke-virtual {v13, v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    goto :goto_3

    .line 656
    :cond_7
    const-string/jumbo v2, "wb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 657
    const-string v2, "EVS-WB"

    invoke-virtual {v13, v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    goto :goto_3

    .line 658
    :cond_8
    const-string v2, "nb"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 659
    const-string v2, "EVS-NB"

    invoke-virtual {v13, v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    .line 661
    .end local v0    # "send_evs_bandwidth":Ljava/lang/String;
    :cond_9
    :goto_3
    goto :goto_5

    :cond_a
    const-string v0, "AMR-WB"

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "AMRBE-WB"

    invoke-virtual {v6, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_4

    .line 664
    :cond_b
    const-string v0, "AMR-NB"

    invoke-virtual {v13, v0}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    goto :goto_5

    .line 662
    :cond_c
    :goto_4
    invoke-virtual {v13, v0}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    .line 667
    :goto_5
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportClir()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getCli()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_d
    const/4 v0, 0x0

    :goto_6
    move-object v2, v13

    .end local v13    # "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    .local v2, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    move-object v13, v0

    .line 668
    .local v13, "cli":Ljava/lang/String;
    iput-object v2, v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    .line 669
    iput-object v7, v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mLock:Ljava/util/concurrent/CountDownLatch;

    .line 671
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v2

    .end local v2    # "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    .local v25, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    const-string v2, "makeCall: Do device support 3gpp 24.390 USSI?"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 672
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getSupport3gppUssi()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 671
    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    if-eqz v23, :cond_e

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupport3gppUssi()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_7

    :cond_e
    const/4 v0, 0x0

    :goto_7
    move v2, v0

    .line 675
    .local v2, "is24390Ussd":Z
    invoke-virtual {v14}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    iget v4, v8, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getLetteringText()Ljava/lang/String;

    move-result-object v21

    .line 676
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getDialingNumber()Ljava/lang/String;

    move-result-object v26

    .line 677
    if-eqz v2, :cond_f

    move/from16 v27, v2

    .end local v2    # "is24390Ussd":Z
    .local v27, "is24390Ussd":Z
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getDialingNumber()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v28, v6

    const/4 v6, 0x0

    .end local v6    # "audioCodec":Ljava/lang/String;
    .local v28, "audioCodec":Ljava/lang/String;
    invoke-direct {v1, v2, v5, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->createUssdContents(ILjava/lang/String;I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v2

    goto :goto_8

    .end local v27    # "is24390Ussd":Z
    .end local v28    # "audioCodec":Ljava/lang/String;
    .restart local v2    # "is24390Ussd":Z
    .restart local v6    # "audioCodec":Ljava/lang/String;
    :cond_f
    move/from16 v27, v2

    move-object/from16 v28, v6

    .end local v2    # "is24390Ussd":Z
    .end local v6    # "audioCodec":Ljava/lang/String;
    .restart local v27    # "is24390Ussd":Z
    .restart local v28    # "audioCodec":Ljava/lang/String;
    const/4 v2, 0x0

    .line 678
    :goto_8
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getPEmergencyInfoOfAtt()Ljava/lang/String;

    move-result-object v5

    .line 679
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getAlertInfo()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getLteEpsOnlyAttached()Z

    move-result v20

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getP2p()Ljava/util/List;

    move-result-object v29

    .line 680
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getMdecBoundSessionId()I

    move-result v30

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/CallSetupData;->getComposerData()Landroid/os/Bundle;

    move-result-object v31

    .line 681
    const/4 v6, 0x1

    invoke-virtual {v1, v6, v8}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v32

    .line 675
    move-object v6, v11

    move-object v1, v7

    .end local v7    # "lock":Ljava/util/concurrent/CountDownLatch;
    .local v1, "lock":Ljava/util/concurrent/CountDownLatch;
    move-object v7, v0

    move-object v3, v8

    const/16 v33, -0x1

    .end local v8    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v3, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    move-object/from16 v8, v24

    move-object/from16 v34, v9

    const v0, 0x30000001

    .end local v9    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v34, "mno":Lcom/sec/internal/ims/util/Mno;
    move v9, v4

    move-object v4, v10

    move-object/from16 v10, v21

    move-object/from16 v35, v11

    .end local v11    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .local v35, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    move-object/from16 v11, v26

    move/from16 v26, v12

    .end local v12    # "type":I
    .local v26, "type":I
    move-object v12, v2

    move-object v2, v14

    .end local v14    # "uri":Lcom/sec/ims/util/ImsUri;
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    move-object v14, v5

    move-object v5, v15

    move-object/from16 v15, p3

    move-object/from16 v16, v19

    move/from16 v17, v20

    move-object/from16 v18, v29

    move/from16 v19, v30

    move-object/from16 v20, v31

    move-object/from16 v21, v32

    invoke-virtual/range {v6 .. v21}, Lcom/sec/internal/ims/imsservice/UserAgent;->makeCall(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;ZLjava/util/List;ILandroid/os/Bundle;Landroid/os/Message;)V

    .line 684
    const-wide/16 v6, 0x7530

    :try_start_0
    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v6, v7, v8}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v6, :cond_10

    .line 685
    :try_start_1
    const-string v0, "makeCall: timeout."

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 686
    return v33

    .line 688
    :catch_0
    move-exception v0

    move-object v6, v3

    move/from16 v3, p4

    goto :goto_9

    .line 690
    :cond_10
    nop

    .line 692
    iget-object v6, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    if-eqz v6, :cond_11

    iget-object v6, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 693
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v6

    if-eqz v6, :cond_11

    .line 694
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "makeCall: call failed. reason "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->reason()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    return v33

    .line 697
    :cond_11
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "MakeCall,"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v6, v3

    move/from16 v3, p4

    .end local v3    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v6, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 698
    iget v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    return v0

    .line 688
    .end local v6    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .restart local v3    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :catch_1
    move-exception v0

    move-object v6, v3

    move/from16 v3, p4

    .line 689
    .end local v3    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v0, "e":Ljava/lang/InterruptedException;
    .restart local v6    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :goto_9
    return v33
.end method

.method public modifyCallType(III)I
    .locals 5
    .param p1, "sessionId"    # I
    .param p2, "oldType"    # I
    .param p3, "newType"    # I

    .line 1110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "modifyCallType(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", oldType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", newType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1114
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1115
    const-string v2, "modifyCallType(): session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1116
    const/4 v1, -0x1

    return v1

    .line 1119
    :cond_0
    const v1, 0x30000005

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ModifyCall,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1121
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v1, v2, p2, p3}, Lcom/sec/internal/ims/imsservice/UserAgent;->modifyCallType(III)V

    .line 1122
    const/4 v1, 0x0

    return v1
.end method

.method public proceedIncomingCall(ILjava/util/HashMap;)I
    .locals 4
    .param p1, "sessionId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 781
    .local p2, "headers":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "proceedIncomingCall: sessoinId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 784
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 785
    const-string/jumbo v2, "proceedIncomingCall: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 786
    const/4 v1, -0x1

    return v1

    .line 789
    :cond_0
    const v1, 0x30000002

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IncomingCall,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 790
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p2, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->progressIncomingCall(ILjava/util/HashMap;Landroid/os/Message;)V

    .line 791
    const/4 v1, 0x0

    return v1
.end method

.method public publishDialog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 9
    .param p1, "regId"    # I
    .param p2, "origUri"    # Ljava/lang/String;
    .param p3, "dispName"    # Ljava/lang/String;
    .param p4, "xmlBody"    # Ljava/lang/String;
    .param p5, "expires"    # I

    .line 1338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "publishDialog: regId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1340
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUaByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1341
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v2, -0x1

    if-nez v0, :cond_0

    .line 1342
    const-string/jumbo v3, "publishDialog: UserAgent not found."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    return v2

    .line 1345
    :cond_0
    invoke-static {p2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    .line 1347
    .local v8, "publishUri":Lcom/sec/ims/util/ImsUri;
    if-nez v8, :cond_1

    .line 1348
    const-string/jumbo v3, "publishUri Uri is wrong"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1349
    return v2

    .line 1352
    :cond_1
    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x0

    move-object v2, v0

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->publishDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/os/Message;)V

    .line 1354
    const/4 v1, 0x0

    return v1
.end method

.method public pullingCall(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/Dialog;)I
    .locals 18
    .param p1, "regId"    # I
    .param p2, "taruri"    # Ljava/lang/String;
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "origUri"    # Ljava/lang/String;
    .param p5, "targetDialog"    # Lcom/sec/ims/Dialog;

    .line 1280
    move-object/from16 v1, p0

    move-object/from16 v8, p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "pullingCall: regId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p1

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " taruri "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " msisdn "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1281
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " targetDialog "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1282
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1280
    const-string v10, "ResipVolteHandler"

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1284
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUaByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v11

    .line 1285
    .local v11, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v12, -0x1

    if-nez v11, :cond_0

    .line 1286
    const-string/jumbo v0, "pullingCall: UserAgent not found."

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1287
    return v12

    .line 1289
    :cond_0
    invoke-static/range {p2 .. p2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    .line 1291
    .local v13, "pullingUri":Lcom/sec/ims/util/ImsUri;
    if-nez v13, :cond_1

    .line 1292
    const-string v0, "Pulling Uri is wrong"

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1293
    return v12

    .line 1295
    :cond_1
    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v14

    .line 1296
    .local v14, "mno":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "targetDialog.getCallType()= "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mno="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1297
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->isVideoPortZero()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->isPullAvailable()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1296
    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    const-string v0, "VZW"

    invoke-virtual {v14, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    .line 1300
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->isVideoPortZero()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->isPullAvailable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1301
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 1302
    const/4 v0, 0x2

    invoke-virtual {v8, v0}, Lcom/sec/ims/Dialog;->setCallType(I)V

    .line 1303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "recover call type= "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1306
    :cond_2
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object v15, v0

    .line 1307
    .local v15, "lock":Ljava/util/concurrent/CountDownLatch;
    new-instance v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-object/from16 v7, p3

    invoke-direct {v0, v11, v13, v7}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;-><init>(Lcom/sec/internal/ims/imsservice/UserAgent;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    move-object v6, v0

    .line 1308
    .local v6, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/Dialog;->getCallType()I

    move-result v0

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v0

    iput v0, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mCallType:I

    .line 1309
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallParams;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/data/CallParams;-><init>()V

    move-object v5, v0

    .line 1310
    .local v5, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    const-string v0, "AMR-WB"

    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/volte2/data/CallParams;->setAudioCodec(Ljava/lang/String;)V

    .line 1311
    iput-object v5, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    .line 1312
    iput-object v15, v6, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mLock:Ljava/util/concurrent/CountDownLatch;

    .line 1314
    invoke-virtual {v13}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v0, 0x6

    .line 1315
    invoke-virtual {v1, v0, v6}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1314
    move-object v2, v11

    move-object/from16 v16, v5

    .end local v5    # "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    .local v16, "param":Lcom/sec/internal/ims/volte2/data/CallParams;
    move-object/from16 v5, p4

    move-object/from16 v17, v6

    .end local v6    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v17, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    move-object/from16 v6, p5

    move-object v7, v0

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->pullingCall(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/Dialog;Landroid/os/Message;)V

    .line 1318
    const-wide/16 v2, 0x7530

    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v15, v2, v3, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v0, :cond_3

    .line 1319
    :try_start_1
    const-string/jumbo v0, "pullingCall: timeout."

    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1320
    return v12

    .line 1322
    :catch_0
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_0

    .line 1324
    :cond_3
    nop

    .line 1326
    move-object/from16 v2, v17

    .end local v17    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v2, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    if-eqz v0, :cond_4

    iget-object v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    .line 1327
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->result()I

    move-result v0

    if-eqz v0, :cond_4

    .line 1328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pullingCall: call failed. reason "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mResponse:Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/Response_/CallResponse;->reason()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1329
    return v12

    .line 1332
    :cond_4
    iget v0, v2, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    return v0

    .line 1322
    .end local v2    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .restart local v17    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :catch_1
    move-exception v0

    move-object/from16 v2, v17

    .line 1323
    .end local v17    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    .local v0, "e":Ljava/lang/InterruptedException;
    .restart local v2    # "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    :goto_0
    return v12
.end method

.method public registerForCallStateEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 394
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForCallStateEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 396
    return-void
.end method

.method public registerForCdpnInfoEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 466
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForCdpnInfoEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 467
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 468
    return-void
.end method

.method public registerForDedicatedBearerNotifyEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 472
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForDedicatedBearerNotifyEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 474
    return-void
.end method

.method public registerForDialogEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 442
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForDialogEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 444
    return-void
.end method

.method public registerForDialogSubscribeStatus(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 454
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForDialogSubscribeStatus"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 456
    return-void
.end method

.method public registerForDtmfEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 496
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForDtmfEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDtmfEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 498
    return-void
.end method

.method public registerForIncomingCallEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 406
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForCallStateEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mIncomingCallEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 408
    return-void
.end method

.method public registerForReferStatus(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 430
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForReferStatus:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 432
    return-void
.end method

.method public registerForRrcConnectionEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 484
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForRrcConnectionEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 485
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 486
    return-void
.end method

.method public registerForRtpLossRateNoti(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 532
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForRtpLossRateNoti:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 534
    return-void
.end method

.method public registerForSIPMSGEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 520
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForSIPMSGEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mSIPMSGNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 522
    return-void
.end method

.method public registerForTextEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 508
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForTextEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTextEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/RegistrantList;->add(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 510
    return-void
.end method

.method public registerForUssdEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 418
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "registerForUssdEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mUssdEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 420
    return-void
.end method

.method public rejectCall(IILcom/sec/ims/util/SipError;)I
    .locals 4
    .param p1, "sessionId"    # I
    .param p2, "callType"    # I
    .param p3, "sipError"    # Lcom/sec/ims/util/SipError;

    .line 703
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "rejectCall: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " callType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 707
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 708
    const-string/jumbo v2, "rejectCall: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 709
    const/4 v1, -0x1

    return v1

    .line 712
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p3, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->rejectCall(ILcom/sec/ims/util/SipError;Landroid/os/Message;)V

    .line 713
    const/4 v1, 0x0

    return v1
.end method

.method public rejectModifyCallType(II)I
    .locals 5
    .param p1, "sessionId"    # I
    .param p2, "reason"    # I

    .line 1150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "rejectModifyCallType(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reason"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1153
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1154
    const-string/jumbo v2, "rejectModifyCallType(): session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1155
    const/4 v1, -0x1

    return v1

    .line 1158
    :cond_0
    const v1, 0x30000007

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RejectModifyCall,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1160
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v1, v2, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->rejectModifyCallType(II)V

    .line 1161
    const/4 v1, 0x0

    return v1
.end method

.method public removeParticipantFromNWayConferenceCall(II)I
    .locals 4
    .param p1, "confCallSessionId"    # I
    .param p2, "participantId"    # I

    .line 1065
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeParticipantFromNWayConferenceCall ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") removeSession "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1068
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1069
    .local v0, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1070
    const-string v2, "No conference session to add a participant"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1071
    const/4 v1, -0x1

    return v1

    .line 1074
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v2, 0x1

    const-string v3, ""

    invoke-virtual {v1, p1, v2, p2, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateConfCall(IIILjava/lang/String;)V

    .line 1075
    const/4 v1, 0x0

    return v1
.end method

.method public removeParticipantFromNWayConferenceCall(ILjava/lang/String;)I
    .locals 4
    .param p1, "confCallSessionId"    # I
    .param p2, "participant"    # Ljava/lang/String;

    .line 1095
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeParticipantFromNWayConferenceCall ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") participant "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1098
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1099
    .local v0, "confCall":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    const/4 v2, -0x1

    if-nez v0, :cond_0

    .line 1100
    const-string v3, "No conference session to add a participant"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    return v2

    .line 1104
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v3, 0x1

    invoke-virtual {v1, p1, v3, v2, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateConfCall(IIILjava/lang/String;)V

    .line 1105
    const/4 v1, 0x0

    return v1
.end method

.method public replyModifyCallType(IIII)I
    .locals 6
    .param p1, "sessionId"    # I
    .param p2, "curType"    # I
    .param p3, "repType"    # I
    .param p4, "reqType"    # I

    .line 1127
    const-string v5, ""

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->replyModifyCallType(IIIILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public replyModifyCallType(IIIILjava/lang/String;)I
    .locals 9
    .param p1, "sessionId"    # I
    .param p2, "curType"    # I
    .param p3, "repType"    # I
    .param p4, "reqType"    # I
    .param p5, "cmcCallTime"    # Ljava/lang/String;

    .line 1132
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "replyModifyCallType(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reqType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", curType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", repType "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cmcCallTime "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1136
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1137
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1138
    const-string/jumbo v2, "replyModifyCallType(): session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1139
    const/4 v1, -0x1

    return v1

    .line 1142
    :cond_0
    const v1, 0x30000006

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ReplyModifyCall,"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1144
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    move v5, p2

    move v6, p3

    move v7, p4

    move-object v8, p5

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->replyModifyCallType(IIIILjava/lang/String;)V

    .line 1145
    const/4 v1, 0x0

    return v1
.end method

.method public resumeCall(I)I
    .locals 5
    .param p1, "sessionId"    # I

    .line 872
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "resumeCall: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 875
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 876
    const-string/jumbo v2, "resumeCall: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->dumpCall()V

    .line 878
    const/4 v1, -0x1

    return v1

    .line 882
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mParam:Lcom/sec/internal/ims/volte2/data/CallParams;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/data/CallParams;->setIndicationFlag(I)V

    .line 883
    const v1, 0x30000004

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ResumeCall,"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 884
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    const/4 v3, 0x5

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->resumeCall(ILandroid/os/Message;)V

    .line 885
    return v2
.end method

.method public sendInfo(IILjava/lang/String;I)I
    .locals 9
    .param p1, "sessionId"    # I
    .param p2, "callType"    # I
    .param p3, "request"    # Ljava/lang/String;
    .param p4, "ussdType"    # I

    .line 1456
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendInfo: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1458
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1459
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->convertToCallTypeForward(I)I

    move-result v8

    .line 1460
    .local v8, "type":I
    if-nez v0, :cond_0

    .line 1461
    const-string/jumbo v2, "sendInfo: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1462
    const/4 v1, -0x1

    return v1

    .line 1465
    :cond_0
    iget-object v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/UserAgent;->getPhoneId()I

    move-result v1

    invoke-direct {p0, v1, p3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->createUssdContents(ILjava/lang/String;I)Lcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;

    move-result-object v6

    const/4 v1, 0x7

    .line 1466
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    .line 1465
    move v3, p1

    move v4, v8

    move v5, p4

    invoke-virtual/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendInfo(IIILcom/sec/internal/ims/imsservice/handler/secims/imsCommonStruc/AdditionalContents;Landroid/os/Message;)V

    .line 1467
    const/4 v1, 0x0

    return v1
.end method

.method public sendReInvite(ILcom/sec/internal/ims/util/SipReason;)I
    .locals 5
    .param p1, "sessionId"    # I
    .param p2, "reason"    # Lcom/sec/internal/ims/util/SipReason;

    .line 1166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendReInvite(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reason "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1168
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1169
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    const/4 v2, -0x1

    if-nez v0, :cond_0

    .line 1170
    const-string/jumbo v3, "sendReInvite(): session not found."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1171
    return v2

    .line 1174
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v3, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v2, p2}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateCall(IIILcom/sec/internal/ims/util/SipReason;)V

    .line 1175
    return v4
.end method

.method public sendText(ILjava/lang/String;I)I
    .locals 3
    .param p1, "sessionId"    # I
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "len"    # I

    .line 825
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendText: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", text: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " len : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 828
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 829
    const-string/jumbo v2, "sendText: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    const/4 v1, -0x1

    return v1

    .line 833
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    invoke-virtual {v1, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/UserAgent;->sendText(ILjava/lang/String;I)V

    .line 834
    const/4 v1, 0x0

    return v1
.end method

.method public setAutomaticMode(IZ)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "mode"    # Z

    .line 1388
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAutomaticMode:[Z

    aput-boolean p2, v0, p1

    .line 1389
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    aget v1, v1, p1

    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->TTY_MODE_OFF:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    aget v1, v1, p1

    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRttMode:[I

    aget v2, v2, p1

    sget v5, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-ne v2, v5, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-virtual {v0, p1, v1, v3, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->configCall(IZZZ)V

    .line 1393
    return-void
.end method

.method public setRttMode(II)V
    .locals 5
    .param p1, "phoneId"    # I
    .param p2, "mode"    # I

    .line 1398
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRttMode:[I

    aget v1, v0, p1

    if-eq v1, p2, :cond_8

    .line 1399
    aput p2, v0, p1

    .line 1400
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    aget v1, v1, p1

    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->TTY_MODE_OFF:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    aget v1, v1, p1

    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-ne p2, v2, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAutomaticMode:[Z

    aget-boolean v2, v2, p1

    invoke-virtual {v0, p1, v1, v3, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->configCall(IZZZ)V

    .line 1404
    const-string v0, "mmtel"

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1405
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_2

    .line 1406
    const-string v1, "mmtel-video"

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1408
    :cond_2
    const/4 v1, 0x1

    .line 1409
    .local v1, "textMode":I
    if-eqz v0, :cond_8

    .line 1410
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_5

    .line 1411
    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-eq p2, v2, :cond_4

    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE_OFF:I

    if-ne p2, v2, :cond_3

    goto :goto_2

    .line 1415
    :cond_3
    const/4 v1, 0x2

    goto :goto_3

    .line 1413
    :cond_4
    :goto_2
    const/4 v1, 0x3

    goto :goto_3

    .line 1417
    :cond_5
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_7

    .line 1418
    sget v2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-ne p2, v2, :cond_6

    .line 1419
    const/4 v1, 0x3

    goto :goto_3

    .line 1421
    :cond_6
    const/4 v1, 0x0

    .line 1424
    :cond_7
    :goto_3
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v2, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->setTextMode(II)V

    .line 1425
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RTT mode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " convert to TextMode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ResipVolteHandler"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1428
    .end local v0    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v1    # "textMode":I
    :cond_8
    return-void
.end method

.method public setTtyMode(III)I
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "sessionID"    # I
    .param p3, "ttyMode"    # I

    .line 1359
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTtyMode:[I

    aget v1, v0, p1

    const/4 v2, 0x0

    if-eq v1, p3, :cond_4

    .line 1360
    aput p3, v0, p1

    .line 1361
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    sget v1, Lcom/sec/ims/extensions/Extensions$TelecomManager;->TTY_MODE_OFF:I

    const/4 v3, 0x1

    if-eq p3, v1, :cond_0

    sget v1, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-eq p3, v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRttMode:[I

    aget v4, v4, p1

    sget v5, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-ne v4, v5, :cond_1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAutomaticMode:[Z

    aget-boolean v4, v4, p1

    invoke-virtual {v0, p1, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->configCall(IZZZ)V

    .line 1366
    const-string v0, "mmtel"

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1367
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    if-nez v0, :cond_2

    .line 1368
    const-string v1, "mmtel-video"

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUa(ILjava/lang/String;)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1371
    :cond_2
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/UserAgent;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getTtyType()I

    move-result v1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_4

    .line 1373
    sget v1, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    if-ne p3, v1, :cond_3

    .line 1374
    const/4 v1, 0x3

    .local v1, "textMode":I
    goto :goto_2

    .line 1376
    .end local v1    # "textMode":I
    :cond_3
    const/4 v1, 0x2

    .line 1378
    .restart local v1    # "textMode":I
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "TTY mode "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " convert to TextMode "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ResipVolteHandler"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1379
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v3, p1, v1}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->setTextMode(II)V

    .line 1383
    .end local v0    # "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    .end local v1    # "textMode":I
    :cond_4
    return v2
.end method

.method public startNWayConferenceCall(ILcom/sec/internal/ims/volte2/data/ConfCallSetupData;)I
    .locals 28
    .param p1, "regId"    # I
    .param p2, "data"    # Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;

    .line 890
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startNWayConferenceCall: regId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ResipVolteHandler"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUaByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 893
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const/4 v4, -0x1

    if-nez v0, :cond_0

    .line 894
    const-string/jumbo v5, "startNWayConferenceCall: no UserAgent found."

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    return v4

    .line 897
    :cond_0
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getConferenceUri()Ljava/lang/String;

    move-result-object v19

    .line 898
    .local v19, "confUri":Ljava/lang/String;
    if-nez v19, :cond_1

    .line 899
    const-string/jumbo v5, "startNWayConferenceCall: conference server uri is not configured."

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 900
    return v4

    .line 903
    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->isSubscriptionEnabled()Ljava/lang/String;

    move-result-object v20

    .line 904
    .local v20, "confSubscribe":Ljava/lang/String;
    if-nez v20, :cond_2

    .line 905
    const-string/jumbo v5, "startNWayConferenceCall: confSubscribe no global xml file"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    return v4

    .line 909
    :cond_2
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getSubscribeDialogType()Ljava/lang/String;

    move-result-object v21

    .line 910
    .local v21, "subscribeDialogType":Ljava/lang/String;
    if-nez v21, :cond_3

    .line 911
    const-string/jumbo v5, "startNWayConferenceCall: subscribeDialogType no global xml file"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 912
    return v4

    .line 915
    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getReferUriType()Ljava/lang/String;

    move-result-object v22

    .line 916
    .local v22, "referUriType":Ljava/lang/String;
    if-nez v22, :cond_4

    .line 917
    const-string/jumbo v5, "startNWayConferenceCall: referUriType no global xml file"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 918
    return v4

    .line 921
    :cond_4
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getRemoveReferUriType()Ljava/lang/String;

    move-result-object v23

    .line 922
    .local v23, "removeReferUriType":Ljava/lang/String;
    if-nez v23, :cond_5

    .line 923
    const-string/jumbo v5, "startNWayConferenceCall: removeReferUriType no global xml file"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    return v4

    .line 927
    :cond_5
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getReferUriAsserted()Ljava/lang/String;

    move-result-object v24

    .line 928
    .local v24, "referUriAsserted":Ljava/lang/String;
    if-nez v24, :cond_6

    .line 929
    const-string/jumbo v5, "startNWayConferenceCall: referUriAsserted no global xml file"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 930
    return v4

    .line 933
    :cond_6
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getUseAnonymousUpdate()Ljava/lang/String;

    move-result-object v25

    .line 934
    .local v25, "useAnonymousUpdate":Ljava/lang/String;
    if-nez v25, :cond_7

    .line 935
    const-string/jumbo v5, "startNWayConferenceCall: useAnonymousUpdate no global xml file"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    return v4

    .line 939
    :cond_7
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getSupportPrematureEnd()Z

    move-result v26

    .line 941
    .local v26, "supportPrematureEnd":Z
    const/4 v5, 0x0

    .line 942
    .local v5, "origUri":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    if-eqz v6, :cond_8

    .line 943
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getOriginatingUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v27, v5

    goto :goto_0

    .line 942
    :cond_8
    move-object/from16 v27, v5

    .line 946
    .end local v5    # "origUri":Ljava/lang/String;
    .local v27, "origUri":Ljava/lang/String;
    :goto_0
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getParticipants()Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_a

    .line 947
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getSessionIds()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_9

    .line 948
    const-string/jumbo v5, "startNWayConferenceCall: not enough sessionIds"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    return v4

    .line 951
    :cond_9
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getSessionIds()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 952
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getSessionIds()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getCallType()I

    move-result v10

    .line 954
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getExtraSipHeaders()Ljava/util/HashMap;

    move-result-object v18

    .line 951
    move-object/from16 v4, p0

    move-object v5, v0

    move-object/from16 v6, v19

    move-object/from16 v7, v27

    move-object/from16 v11, v20

    move-object/from16 v12, v21

    move-object/from16 v13, v22

    move-object/from16 v14, v23

    move-object/from16 v15, v24

    move-object/from16 v16, v25

    move/from16 v17, v26

    invoke-direct/range {v4 .. v18}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->startNWayConferenceCall(Lcom/sec/internal/ims/imsservice/UserAgent;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/HashMap;)I

    move-result v3

    return v3

    .line 956
    :cond_a
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getParticipants()Ljava/util/List;

    move-result-object v8

    .line 957
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getCallType()I

    move-result v9

    .line 959
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/volte2/data/ConfCallSetupData;->getExtraSipHeaders()Ljava/util/HashMap;

    move-result-object v17

    .line 956
    move-object/from16 v4, p0

    move-object v5, v0

    move-object/from16 v6, v19

    move-object/from16 v7, v27

    move-object/from16 v10, v20

    move-object/from16 v11, v21

    move-object/from16 v12, v22

    move-object/from16 v13, v23

    move-object/from16 v14, v24

    move-object/from16 v15, v25

    move/from16 v16, v26

    invoke-direct/range {v4 .. v17}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->startNWayConferenceCall(Lcom/sec/internal/ims/imsservice/UserAgent;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/HashMap;)I

    move-result v3

    return v3
.end method

.method public startVideoEarlyMedia(I)I
    .locals 3
    .param p1, "sessionId"    # I

    .line 1472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startVideoEarlyMedia(): sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1473
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1474
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1475
    const-string/jumbo v2, "startVideoEarlyMedia(): session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1476
    const/4 v1, -0x1

    return v1

    .line 1478
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/UserAgent;->startVideoEarlyMedia(I)V

    .line 1479
    const/4 v1, 0x0

    return v1
.end method

.method public transferCall(ILjava/lang/String;)I
    .locals 5
    .param p1, "sessionId"    # I
    .param p2, "taruri"    # Ljava/lang/String;

    .line 1250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "transferCall: sessionId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " taruri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1251
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1250
    const-string v1, "ResipVolteHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1253
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getCallBySession(I)Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;

    move-result-object v0

    .line 1254
    .local v0, "call":Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;
    if-nez v0, :cond_0

    .line 1255
    const-string/jumbo v2, "transferCall: session not found."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1256
    const/4 v1, -0x1

    return v1

    .line 1259
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mUa:Lcom/sec/internal/ims/imsservice/UserAgent;

    iget v2, v0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$Call;->mSessionId:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, p2, v4, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->transferCall(ILjava/lang/String;ILandroid/os/Message;)V

    .line 1260
    return v4
.end method

.method public unregisterForCallStateEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 400
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForCallStateEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCallStateEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 402
    return-void
.end method

.method public unregisterForCdpnInfoEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 544
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForCdpnInfoEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mCdpnInfoRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 546
    return-void
.end method

.method public unregisterForDedicatedBearerNotifyEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 478
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForDedicatedBearerNotifyEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDedicatedBearerEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 480
    return-void
.end method

.method public unregisterForDialogEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 448
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForDialogEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 450
    return-void
.end method

.method public unregisterForDialogSubscribeStatus(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 460
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForDialogSubscribeStatus"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDialogSubscribeStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 462
    return-void
.end method

.method public unregisterForDtmfEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;

    .line 502
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForDtmfEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mDtmfEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 504
    return-void
.end method

.method public unregisterForIncomingCallEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 412
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForCallStateEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mIncomingCallEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 414
    return-void
.end method

.method public unregisterForReferStatus(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 436
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForReferStatus:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mReferStatusRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 438
    return-void
.end method

.method public unregisterForRrcConnectionEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 490
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForRrcConnectionEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRrcConnectionEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 492
    return-void
.end method

.method public unregisterForRtpLossRateNoti(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 538
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForRtpLossRateNoti:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mRtpLossRateNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 540
    return-void
.end method

.method public unregisterForSIPMSGEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;

    .line 526
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForSIPMSGEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mSIPMSGNotiRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 528
    return-void
.end method

.method public unregisterForTextEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;

    .line 514
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForTextEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mTextEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 516
    return-void
.end method

.method public unregisterForUssdEvent(Landroid/os/Handler;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;

    .line 424
    const-string v0, "ResipVolteHandler"

    const-string/jumbo v1, "unregisterForUssdEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mUssdEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 426
    return-void
.end method

.method public updateAudioInterface(ILjava/lang/String;)V
    .locals 6
    .param p1, "regId"    # I
    .param p2, "mode"    # Ljava/lang/String;

    .line 1433
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->getUaByRegId(I)Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    .line 1435
    .local v0, "ua":Lcom/sec/internal/ims/imsservice/UserAgent;
    const-string v1, "ResipVolteHandler"

    if-nez v0, :cond_0

    .line 1436
    const-string v2, "Not Registered Volte Services"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1437
    return-void

    .line 1440
    :cond_0
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1441
    .local v2, "lock":Ljava/util/concurrent/CountDownLatch;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mAudioInterfaceHandler:Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;

    const/16 v4, 0x8

    .line 1442
    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler$AudioInterfaceHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 1441
    invoke-virtual {v0, p2, v3}, Lcom/sec/internal/ims/imsservice/UserAgent;->updateAudioInterface(Ljava/lang/String;Landroid/os/Message;)V

    .line 1445
    const-wide/16 v3, 0x3e8

    :try_start_0
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v3, v4, v5}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1446
    const-string/jumbo v3, "updateAudioInterface: timeout."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1447
    return-void

    .line 1451
    :cond_1
    nop

    .line 1452
    return-void

    .line 1449
    :catch_0
    move-exception v1

    .line 1450
    .local v1, "e":Ljava/lang/InterruptedException;
    return-void
.end method

.method public updateScreenOnOff(II)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "on"    # I

    .line 1484
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->updateScreenOnOff(II)V

    .line 1485
    return-void
.end method

.method public updateXqEnable(IZ)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "enable"    # Z

    .line 1489
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/ResipVolteHandler;->mStackIf:Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;->updateXqEnable(IZ)V

    .line 1490
    return-void
.end method
