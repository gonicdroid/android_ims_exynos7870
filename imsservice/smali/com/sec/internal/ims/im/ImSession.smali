.class public Lcom/sec/internal/ims/im/ImSession;
.super Lcom/sec/internal/ims/util/StateMachine;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/ImSession$ClosedState;,
        Lcom/sec/internal/ims/im/ImSession$ClosingState;,
        Lcom/sec/internal/ims/im/ImSession$EstablishedState;,
        Lcom/sec/internal/ims/im/ImSession$StartingState;,
        Lcom/sec/internal/ims/im/ImSession$InitialState;,
        Lcom/sec/internal/ims/im/ImSession$DefaultState;,
        Lcom/sec/internal/ims/im/ImSession$Builder;,
        Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;,
        Lcom/sec/internal/ims/im/ImSession$ClosedReason;,
        Lcom/sec/internal/ims/im/ImSession$SessionState;
    }
.end annotation


# static fields
.field private static final DEFAULT_WAKE_LOCK_TIMEOUT:J = 0xbb8L

.field private static final DEFER_WITHOUT_STARTSESSION:I = 0x0

.field private static final DEFER_WITH_STARTSESSION:I = 0x1

.field private static final EVENT_ACCEPT_SESSION:I = 0x41e

.field private static final EVENT_ACCEPT_SESSION_DONE:I = 0x3f1

.field private static final EVENT_ACCEPT_SNF_SESSION_DONE:I = 0x3f3

.field private static final EVENT_ADD_PARTICIPANTS:I = 0x3f9

.field private static final EVENT_ADD_PARTICIPANTS_DONE:I = 0x3fa

.field private static final EVENT_ATTACH_FILE:I = 0x3f4

.field private static final EVENT_CHANGE_GC_ICON:I = 0x426

.field private static final EVENT_CHANGE_GC_ICON_DONE:I = 0x427

.field private static final EVENT_CHANGE_GC_LEADER:I = 0x412

.field private static final EVENT_CHANGE_GC_LEADER_DONE:I = 0x413

.field private static final EVENT_CHANGE_GC_SUBJECT:I = 0x41a

.field private static final EVENT_CHANGE_GC_SUBJECT_DONE:I = 0x41b

.field private static final EVENT_CHANGE_GROUP_ALIAS:I = 0x41c

.field private static final EVENT_CHANGE_GROUP_ALIAS_DONE:I = 0x41d

.field private static final EVENT_CLOSE_ALL_SESSION:I = 0x3f6

.field private static final EVENT_CLOSE_SESSION_DONE:I = 0x3f7

.field private static final EVENT_CONFERENCE_INFO_UPDATED:I = 0x403

.field private static final EVENT_DELIVERY_TIMEOUT:I = 0x420

.field private static final EVENT_DOWNLOAD_GROUP_ICON_DONE:I = 0x428

.field private static final EVENT_EXTEND_TO_GROUP_CHAT:I = 0x3fb

.field private static final EVENT_EXTEND_TO_GROUP_CHAT_DONE:I = 0x3fc

.field private static final EVENT_FILE_COMPLETE:I = 0x404

.field private static final EVENT_FORCE_CLOSE_SESSION:I = 0x409

.field private static final EVENT_MESSAGE_REVOKE_OPERATION_TIMEOUT:I = 0x424

.field private static final EVENT_MESSAGE_REVOKE_TIMER_EXPIRED:I = 0x423

.field private static final EVENT_PROCESS_INCOMING_SESSION:I = 0x3f0

.field private static final EVENT_PROCESS_INCOMING_SNF_SESSION:I = 0x3f2

.field private static final EVENT_RECEIVE_ISCOMPOSING_TIMEOUT:I = 0x407

.field private static final EVENT_RECEIVE_MESSAGE:I = 0x3ed

.field private static final EVENT_RECEIVE_SLM_MESSAGE:I = 0x401

.field private static final EVENT_REFRESH_CAPEX_UPDATE:I = 0x419

.field private static final EVENT_REJECT_SESSION:I = 0x40e

.field private static final EVENT_REJECT_SESSION_DONE:I = 0x40f

.field private static final EVENT_REJOIN_IM_GC_SESSION:I = 0x417

.field private static final EVENT_REJOIN_IM_GC_SESSION_FOR_BYE:I = 0x41f

.field private static final EVENT_REMOVE_PARTICIPANTS:I = 0x410

.field private static final EVENT_REMOVE_PARTICIPANTS_DONE:I = 0x411

.field private static final EVENT_REQUEST_TIMEOUT:I = 0x429

.field private static final EVENT_RESEND_MESSAGE_REVOKE_REQUEST:I = 0x425

.field private static final EVENT_SEND_DELIVERED_NOTIFICATION:I = 0x3fd

.field private static final EVENT_SEND_DELIVERED_NOTIFICATION_DONE:I = 0x3fe

.field private static final EVENT_SEND_DISPLAYED_NOTIFICATION:I = 0x3ff

.field private static final EVENT_SEND_DISPLAYED_NOTIFICATION_DONE:I = 0x400

.field private static final EVENT_SEND_FILE:I = 0x40d

.field private static final EVENT_SEND_ISCOMPOSING_NOTIFICATION:I = 0x3f5

.field private static final EVENT_SEND_ISCOMPOSING_REFRESH:I = 0x405

.field private static final EVENT_SEND_ISCOMPOSING_TIMEOUT:I = 0x406

.field private static final EVENT_SEND_MESSAGE:I = 0x3eb

.field private static final EVENT_SEND_MESSAGE_DONE:I = 0x3ec

.field private static final EVENT_SEND_MESSAGE_RESPONSE_TIMEOUT:I = 0x40a

.field private static final EVENT_SEND_MESSAGE_REVOKE_REQUEST:I = 0x421

.field private static final EVENT_SEND_MESSAGE_REVOKE_REQUEST_INTERNAL_DONE:I = 0x422

.field private static final EVENT_SEND_SLM_MESSAGE:I = 0x418

.field private static final EVENT_SEND_SLM_MESSAGE_DONE:I = 0x402

.field private static final EVENT_SESSION_CLOSED:I = 0x3f8

.field private static final EVENT_SESSION_ESTABLISHED:I = 0x3ef

.field private static final EVENT_SESSION_ESTABLISHMENT_TIMEOUT:I = 0x40b

.field private static final EVENT_SESSION_TIMEOUT_THRESHOLD:I = 0x416

.field private static final EVENT_SESSION_TIMEOUT_WITHOUT_ACTIVITY:I = 0x415

.field private static final EVENT_START_SESSION:I = 0x3e9

.field private static final EVENT_START_SESSION_DONE:I = 0x3ea

.field private static final EVENT_START_SESSION_PROVISIONAL_RESPONSE:I = 0x40c

.field private static final EVENT_START_SESSION_SYNCHRONOUS_DONE:I = 0x414

.field private static final INVALID_THREAD_ID:I = -0x1

.field protected static final LOG_TAG:Ljava/lang/String;

.field private static final MESSAGE_REVOKE_OPERATION_TIME:I = 0x2710

.field private static final REQUEST_THRESHOLD_TIME:I = 0x1388

.field private static final SEND_MESSAGE_THRESHOLD_TIME:I = 0x12c


# instance fields
.field private final mAcceptTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mAcceptWrappedTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mChatData:Lcom/sec/internal/ims/im/ChatData;

.field private mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

.field private final mChatId:Ljava/lang/String;

.field private mClosedEvent:Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

.field private mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

.field private final mClosedState:Lcom/sec/internal/ims/util/State;

.field private final mClosingState:Lcom/sec/internal/ims/util/State;

.field private final mComposingActiveUris:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field private mComposingNotificationInterval:I

.field private final mConfig:Lcom/sec/internal/ims/im/ImConfig;

.field private final mCurrentMessages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation
.end field

.field private final mDefaultState:Lcom/sec/internal/ims/util/State;

.field private final mDetailedStateMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sec/internal/ims/util/IState;",
            "Lcom/sec/internal/ims/im/ImSession$SessionState;",
            ">;"
        }
    .end annotation
.end field

.field private mDeviceId:Ljava/lang/String;

.field private final mEstablishedImSessionInfo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/im/event/ImSessionInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mEstablishedState:Lcom/sec/internal/ims/util/State;

.field private final mGetter:Lcom/sec/internal/ims/im/IGetter;

.field private final mImSessionInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/event/ImSessionInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

.field private mInProgressRequestCallbacks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field private mInReplyToContributionId:Ljava/lang/String;

.field private mIncomingMessageEvents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final mInitialState:Lcom/sec/internal/ims/util/State;

.field private mInitiator:Lcom/sec/ims/util/ImsUri;

.field private mInitiatorAlias:Ljava/lang/String;

.field private mIsComposing:Z

.field private mIsOfflineGCInvitation:Z

.field private mIsRevokeTimerRunning:Z

.field private mIsTimerExpired:Z

.field private mIsTokenUsed:Z

.field private mIsTriggeredCapex:Z

.field private mLeaderParticipants:Ljava/lang/String;

.field private final mListener:Lcom/sec/internal/ims/im/ImSessionListener;

.field private final mNeedToRevokeMessages:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

.field private mOwnImsi:Ljava/lang/String;

.field private final mParticipants:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/sec/ims/util/ImsUri;",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;"
        }
    .end annotation
.end field

.field private mPendingEvents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/Message;",
            ">;"
        }
    .end annotation
.end field

.field protected final mPendingFileTransfer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/im/FtMessage;",
            ">;"
        }
    .end annotation
.end field

.field private mPhoneId:I

.field protected final mProcessingFileTransfer:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/im/FtMessage;",
            ">;"
        }
    .end annotation
.end field

.field private mRawHandle:Ljava/lang/Object;

.field private mRequestMessageId:Ljava/lang/String;

.field private mRetryTimer:I

.field private mSdpContentType:Ljava/lang/String;

.field private mSendMessageResponseTimeout:I

.field private final mServiceId:Ljava/lang/String;

.field private final mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

.field private final mStartingState:Lcom/sec/internal/ims/util/State;

.field private mStopReason:Lcom/sec/internal/ims/im/ImSessionStopReason;

.field private mSupportedFeatures:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lcom/sec/internal/ims/im/SupportedFeature;",
            ">;"
        }
    .end annotation
.end field

.field private mSwapUriType:Z

.field private mThreadId:I

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field private final mWakeLock:Landroid/os/PowerManager$WakeLock;

.field private final messagesToSendDisplayNotification:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 120
    const-class v0, Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lcom/sec/internal/ims/im/ImSession$Builder;)V
    .locals 13
    .param p1, "builder"    # Lcom/sec/internal/ims/im/ImSession$Builder;

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImSession#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$000(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 522
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$100(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 523
    :cond_0
    nop

    .line 522
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$000(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v1

    .line 523
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 524
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$200(Lcom/sec/internal/ims/im/ImSession$Builder;)Landroid/os/Looper;

    move-result-object v1

    .line 521
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 201
    const/4 v0, -0x1

    iput v0, p0, Lcom/sec/internal/ims/im/ImSession;->mThreadId:I

    .line 216
    iput v0, p0, Lcom/sec/internal/ims/im/ImSession;->mRetryTimer:I

    .line 218
    const-string v0, ""

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    .line 219
    iput v3, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    .line 222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    .line 224
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    .line 226
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIncomingMessageEvents:Ljava/util/List;

    .line 241
    const/16 v0, 0x78

    iput v0, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingNotificationInterval:I

    .line 244
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingActiveUris:Ljava/util/Set;

    .line 247
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    .line 255
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDetailedStateMap:Ljava/util/Map;

    .line 261
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    .line 298
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    .line 299
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    .line 300
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NONE:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 304
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    .line 305
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingEvents:Ljava/util/List;

    .line 3290
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$DefaultState;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImSession$DefaultState;-><init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDefaultState:Lcom/sec/internal/ims/util/State;

    .line 3612
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$InitialState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImSession$InitialState;-><init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInitialState:Lcom/sec/internal/ims/util/State;

    .line 4490
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$StartingState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImSession$StartingState;-><init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mStartingState:Lcom/sec/internal/ims/util/State;

    .line 4918
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$EstablishedState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImSession$EstablishedState;-><init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedState:Lcom/sec/internal/ims/util/State;

    .line 5040
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosingState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImSession$ClosingState;-><init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosingState:Lcom/sec/internal/ims/util/State;

    .line 5149
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$ClosedState;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImSession$ClosedState;-><init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedState:Lcom/sec/internal/ims/util/State;

    .line 525
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$300(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ImSessionListener;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    .line 526
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$400(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 527
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$500(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    .line 528
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$600(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    .line 529
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$700(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 531
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$000(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 532
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$000(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    goto :goto_1

    .line 534
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/im/ChatData;

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$100(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$800(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$900(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v4

    .line 535
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1000(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1100(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v6

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1200(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v7

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1300(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v8

    .line 536
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1400(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v9

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1500(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1600(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v11

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1700(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v12

    move-object v1, v0

    invoke-direct/range {v1 .. v12}, Lcom/sec/internal/ims/im/ChatData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 539
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    .line 540
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1800(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 542
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1200(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_3

    .line 543
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1900(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 544
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    new-instance v3, Lcom/sec/internal/ims/im/ImParticipant;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    sget-object v5, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-direct {v3, v4, v5, v1}, Lcom/sec/internal/ims/im/ImParticipant;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant$Status;Lcom/sec/ims/util/ImsUri;)V

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 546
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_2

    :cond_2
    goto :goto_4

    .line 548
    :cond_3
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$1900(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 549
    .restart local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    new-instance v3, Lcom/sec/internal/ims/im/ImParticipant;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    sget-object v5, Lcom/sec/internal/ims/im/ImParticipant$Status;->INITIAL:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-direct {v3, v4, v5, v1}, Lcom/sec/internal/ims/im/ImParticipant;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant$Status;Lcom/sec/ims/util/ImsUri;)V

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 551
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_3

    .line 555
    :cond_4
    :goto_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getPhoneId()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 557
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2000(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mSdpContentType:Ljava/lang/String;

    .line 558
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2100(Lcom/sec/internal/ims/im/ImSession$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/ImSession;->mThreadId:I

    .line 559
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2200(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mRequestMessageId:Ljava/lang/String;

    .line 560
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2300(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    .line 561
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2400(Lcom/sec/internal/ims/im/ImSession$Builder;)Lcom/sec/internal/ims/im/IGetter;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    .line 563
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "sendmsg_resp_timeout"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/im/ImSession;->mSendMessageResponseTimeout:I

    .line 564
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2500(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    .line 565
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2600(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mAcceptTypes:Ljava/util/List;

    .line 566
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2700(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mAcceptWrappedTypes:Ljava/util/List;

    .line 567
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-static {p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->access$2800(Lcom/sec/internal/ims/im/ImSession$Builder;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 569
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 571
    .local v0, "pm":Landroid/os/PowerManager;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 572
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1, v2}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 574
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->initState()V

    .line 575
    return-void
.end method

.method private FailCurrentMessages(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 5
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 4366
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 4367
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    const/16 v2, 0x3ec

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 4368
    .local v2, "callback":Landroid/os/Message;
    new-instance v3, Lcom/sec/internal/ims/im/event/SendMessageResult;

    invoke-direct {v3, p1, p2}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 4369
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 4370
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .end local v2    # "callback":Landroid/os/Message;
    goto :goto_0

    .line 4371
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 4372
    return-void
.end method

.method private RetryCurrentMessages()V
    .locals 3

    .line 4352
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 4353
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    const-string/jumbo v2, "send pending message "

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4354
    const/16 v2, 0x3eb

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 4355
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_0

    .line 4356
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 4357
    return-void
.end method

.method static synthetic access$10000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$10100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "x2"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;
    .param p3, "x3"    # Z

    .line 119
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/im/ImSession;->onStartSession(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    return-void
.end method

.method static synthetic access$10200(Lcom/sec/internal/ims/im/ImSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsOfflineGCInvitation:Z

    return v0
.end method

.method static synthetic access$10202(Lcom/sec/internal/ims/im/ImSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Z

    .line 119
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsOfflineGCInvitation:Z

    return p1
.end method

.method static synthetic access$10302(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 119
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedEvent:Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    return-object p1
.end method

.method static synthetic access$10400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$10500(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->hasImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$10600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->getPendingSessionInfoByType(Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$10700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$10800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->updateSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    return-void
.end method

.method static synthetic access$10900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIncomingMessageEvents:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$11100(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/State;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mStartingState:Lcom/sec/internal/ims/util/State;

    return-object v0
.end method

.method static synthetic access$11200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/util/IState;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/IState;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    return-void
.end method

.method static synthetic access$11300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$11800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSessionRejectReason;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onRejectSession(Lcom/sec/internal/ims/im/ImSessionRejectReason;)V

    return-void
.end method

.method static synthetic access$11900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$12000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12100(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12200(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12400(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12500(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$12700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$12800(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    return-object v0
.end method

.method static synthetic access$12802(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 119
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    return-object p1
.end method

.method static synthetic access$12900(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ChatData;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    return-object v0
.end method

.method static synthetic access$13000(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$13100(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onStartSessionDone(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$13200(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onCloseSessionDone(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$13300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onAcceptSessionDone(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$13400(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getLatestActiveImSessionInfo()Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$13500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->isFirstMessageInStart(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$13600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$13700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$13800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$13900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/Object;
    .param p2, "x2"    # Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 119
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/ImSession;->handleCloseSession(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    return-void
.end method

.method static synthetic access$14000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$14100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$14200(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$14300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$14400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$14500(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$14600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$14800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$14902(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/ims/util/ImsUri;

    .line 119
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    return-object p1
.end method

.method static synthetic access$15002(Lcom/sec/internal/ims/im/ImSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Z

    .line 119
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ImSession;->mSwapUriType:Z

    return p1
.end method

.method static synthetic access$15100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/EnumSet;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mSupportedFeatures:Ljava/util/EnumSet;

    return-object v0
.end method

.method static synthetic access$15200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onSendImMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    return-void
.end method

.method static synthetic access$15300(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->checkAndUpdateSessionTimeout()V

    return-void
.end method

.method static synthetic access$15400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$15500(Lcom/sec/internal/ims/im/ImSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingNotificationInterval:I

    return v0
.end method

.method static synthetic access$15600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$15700(Lcom/sec/internal/ims/im/ImSession;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # I

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$15800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$15900(Lcom/sec/internal/ims/im/ImSession;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # I

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$16000(Lcom/sec/internal/ims/im/ImSession;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # I

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$16100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$16200(Lcom/sec/internal/ims/im/ImSession;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # I

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    return-void
.end method

.method static synthetic access$16300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$16400(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingActiveUris:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$16500(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->addInProgressRequestCallback(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$16600(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeInProgressRequestCallback(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$16700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$16800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$16900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$17002(Lcom/sec/internal/ims/im/ImSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Z

    .line 119
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsTimerExpired:Z

    return p1
.end method

.method static synthetic access$17100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$17200(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic access$17300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$17400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$17500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$17600(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/UriGenerator;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    return-object v0
.end method

.method static synthetic access$17700(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mSdpContentType:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$17800(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$17900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$18000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mAcceptTypes:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$18100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mAcceptWrappedTypes:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$18200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->addImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    return-void
.end method

.method static synthetic access$18400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$18500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$18600(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$18700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$18800(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$18900(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$19000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$19100(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$19200(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$19300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$19500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$19600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$19700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ChatData$State;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/ChatData$State;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$19800(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$19900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onSendImMessageDone(Lcom/sec/internal/ims/util/AsyncResult;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onReceiveMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/sec/internal/ims/im/ImSession;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    return v0
.end method

.method static synthetic access$3500(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # I

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3600(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    return-void
.end method

.method static synthetic access$3800(Lcom/sec/internal/ims/im/ImSession;I)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # I

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfoByMessageId(I)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3900(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$3902(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/Object;

    .line 119
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic access$4000(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImConfig;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    return-object v0
.end method

.method static synthetic access$4100(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/ArrayDeque;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    return-object v0
.end method

.method static synthetic access$4200(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->sendAggregatedDisplayReport()V

    return-void
.end method

.method static synthetic access$4300(Lcom/sec/internal/ims/im/ImSession;Ljava/util/List;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/util/List;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onSendDisplayedNotification(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$4400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onFileComplete(Lcom/sec/internal/ims/im/FtMessage;)V

    return-void
.end method

.method static synthetic access$4700(Lcom/sec/internal/ims/im/ImSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsComposing:Z

    return v0
.end method

.method static synthetic access$4702(Lcom/sec/internal/ims/im/ImSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Z

    .line 119
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsComposing:Z

    return p1
.end method

.method static synthetic access$4800(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->onForceCloseSession()V

    return-void
.end method

.method static synthetic access$4900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5000(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .param p2, "x2"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 119
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/ImSession;->addImSessionInfo(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$5100(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionInfo;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->handleAcceptSession(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    return-void
.end method

.method static synthetic access$5200(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .param p2, "x2"    # Z

    .line 119
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/im/ImSession;->onIncomingSessionProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V

    return-void
.end method

.method static synthetic access$5300(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/Object;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$5500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/Object;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->releaseWakeLock(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$5600(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onSendSlmMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    return-void
.end method

.method static synthetic access$5700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onSendSlmMessageDone(Lcom/sec/internal/ims/util/AsyncResult;)V

    return-void
.end method

.method static synthetic access$5800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/Object;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$6000(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/Object;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/Object;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->startSessionEstablishmentTimer(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$6100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6200(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IImServiceInterface;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    return-object v0
.end method

.method static synthetic access$6300(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$6400(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingEvents:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$6500(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSessionStopReason;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->handleCloseAllSession(Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    return-void
.end method

.method static synthetic access$6600(Lcom/sec/internal/ims/im/ImSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isVoluntaryDeparture()Z

    move-result v0

    return v0
.end method

.method static synthetic access$6700(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/ImSessionListener;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    return-object v0
.end method

.method static synthetic access$6800(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onSessionClosed(Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V

    return-void
.end method

.method static synthetic access$6900(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onSessionEstablished(Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V

    return-void
.end method

.method static synthetic access$7000(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$7100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7202(Lcom/sec/internal/ims/im/ImSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Z

    .line 119
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsTriggeredCapex:Z

    return p1
.end method

.method static synthetic access$7300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$7400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7500(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->triggerCapex()V

    return-void
.end method

.method static synthetic access$7600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7700(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    .line 119
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onConferenceInfoUpdated(Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V

    return-void
.end method

.method static synthetic access$7800(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->onExpireDeliveryTimeout()V

    return-void
.end method

.method static synthetic access$7900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8000(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$8100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8202(Lcom/sec/internal/ims/im/ImSession;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Z

    .line 119
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsRevokeTimerRunning:Z

    return p1
.end method

.method static synthetic access$8300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/im/IGetter;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    return-object v0
.end method

.method static synthetic access$8400(Lcom/sec/internal/ims/im/ImSession;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$8500(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8800(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8900(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9000(Lcom/sec/internal/ims/im/ImSession;Landroid/os/Message;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Landroid/os/Message;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic access$9100(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9200(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->handleRequestTimeout()V

    return-void
.end method

.method static synthetic access$9300(Lcom/sec/internal/ims/im/ImSession;)Lcom/sec/internal/ims/util/IState;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$9400(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9600(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9700(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;
    .param p1, "x1"    # Ljava/lang/String;

    .line 119
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$9800(Lcom/sec/internal/ims/im/ImSession;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$9900(Lcom/sec/internal/ims/im/ImSession;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImSession;

    .line 119
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->hasActiveImSessionInfo()Z

    move-result v0

    return v0
.end method

.method private acquireWakeLock(Ljava/lang/Object;)V
    .locals 3
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 578
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "acquireWakeLock: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 579
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 580
    return-void
.end method

.method private addImSessionInfo(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 10
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .param p2, "state"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 5586
    new-instance v9, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    iget-object v5, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mContributionId:Ljava/lang/String;

    iget-object v6, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mConversationId:Ljava/lang/String;

    iget-object v8, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSdpContentType:Ljava/lang/String;

    const/4 v7, 0x0

    move-object v0, v9

    move-object v2, p2

    invoke-direct/range {v0 .. v8}, Lcom/sec/internal/ims/im/event/ImSessionInfo;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 5590
    .local v0, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-boolean v1, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsDeferred:Z

    if-eqz v1, :cond_1

    .line 5591
    iget-boolean v1, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsForStoredNoti:Z

    if-eqz v1, :cond_0

    .line 5592
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_NOTIFICATION_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->SNF_SESSION:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    :goto_0
    iput-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    .line 5594
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->addImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 5596
    return-object v0
.end method

.method private addImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V
    .locals 2
    .param p1, "info"    # Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5714
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 5715
    return-void
.end method

.method private addInProgressRequestCallback(Landroid/os/Message;)V
    .locals 3
    .param p1, "cb"    # Landroid/os/Message;

    .line 6319
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addInProgressRequestCallback: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6320
    const/16 v0, 0x429

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    .line 6321
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 6323
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 6324
    return-void
.end method

.method private addToProcessingFileTransfer(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 1
    .param p1, "ftMsg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 5571
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 5572
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5573
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->startFileTransferTimer()V

    .line 5575
    :cond_0
    return-void
.end method

.method private checkAndUpdateSessionTimeout()V
    .locals 6

    .line 5538
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isSessionTimeoutSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5539
    const/16 v0, 0x415

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    .line 5540
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callcomposer\""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-wide/16 v2, 0x3e8

    if-eqz v1, :cond_1

    .line 5543
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getCallComposerTimerIdle()I

    move-result v1

    const-string v4, "checkAndUpdateSessionTimeout serviceId = "

    if-lez v1, :cond_0

    .line 5544
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getCallComposerTimerIdle()I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5545
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 5546
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getCallComposerTimerIdle()I

    move-result v1

    int-to-long v4, v1

    mul-long/2addr v4, v2

    .line 5545
    invoke-virtual {p0, v0, v4, v5}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    goto :goto_0

    .line 5548
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", timer disabled"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    goto :goto_0

    .line 5551
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkAndUpdateSessionTimeout "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getTimerIdle()I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5552
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 5553
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getTimerIdle()I

    move-result v1

    int-to-long v4, v1

    mul-long/2addr v4, v2

    .line 5552
    invoke-virtual {p0, v0, v4, v5}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 5556
    :cond_2
    :goto_0
    return-void
.end method

.method private downloadGroupIcon(Lcom/sec/internal/ims/im/ImIconData;)V
    .locals 30
    .param p1, "iconData"    # Lcom/sec/internal/ims/im/ImIconData;

    .line 6253
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 6254
    const-string v1, "downloadGroupIcon: FT HTTP is not enabled."

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6255
    return-void

    .line 6257
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/im/DownloadFileTask;

    iget v2, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/DownloadFileTask;-><init>(I)V

    .line 6258
    .local v1, "downloadFileTask":Lcom/sec/internal/ims/im/DownloadFileTask;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v3}, Lcom/sec/internal/ims/im/IGetter;->onRequestIncomingFtTransferPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-char v3, Ljava/io/File;->separatorChar:C

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "received_files"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 6259
    .local v2, "dir":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6260
    .local v3, "folder":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->mkdir()Z

    move-result v4

    if-nez v4, :cond_1

    .line 6261
    sget-object v4, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    const-string v5, "downloadGroupIcon: cannot create dir. Use default download directory."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6262
    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 6263
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 6265
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateFileTransferId()Ljava/lang/String;

    move-result-object v4

    .line 6266
    .local v4, "fileName":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-char v6, Ljava/io/File;->separatorChar:C

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 6268
    .local v5, "path":Ljava/lang/String;
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 6269
    .local v6, "params":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/ImIconData;->getIconUri()Ljava/lang/String;

    move-result-object v15

    .line 6270
    .local v15, "url":Ljava/lang/String;
    iget-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpDLUrl()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 6271
    const-string/jumbo v7, "url"

    invoke-interface {v6, v7, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6272
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 6273
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v7

    const-string v8, "ci"

    invoke-interface {v6, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6276
    :cond_2
    sget-object v14, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v7, 0x1

    new-array v13, v7, [Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    new-instance v22, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;

    const-wide/16 v9, 0x1

    iget-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 6279
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsUser()Ljava/lang/String;

    move-result-object v16

    iget-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpCsPwd()Ljava/lang/String;

    move-result-object v17

    iget v7, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 6280
    invoke-direct {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    iget-object v8, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    invoke-interface {v7, v8, v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getFtHttpUserAgent(Lcom/sec/internal/ims/im/ImConfig;Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v20

    iget-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    .line 6281
    const/4 v11, 0x0

    invoke-interface {v7, v11}, Lcom/sec/internal/ims/im/IGetter;->getNetwork(I)Landroid/net/Network;

    move-result-object v21

    iget-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpTrustAllCerts()Z

    move-result v23

    iget-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 6282
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->getFtHttpDLUrl()Ljava/lang/String;

    move-result-object v24

    new-instance v12, Lcom/sec/internal/ims/im/ImSession$1;

    move-object/from16 v8, p1

    invoke-direct {v12, v0, v8, v5}, Lcom/sec/internal/ims/im/ImSession$1;-><init>(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImIconData;Ljava/lang/String;)V

    move-object/from16 v7, v22

    move-object v8, v15

    move/from16 v26, v11

    move-object/from16 v25, v12

    const-wide/16 v11, 0x0

    move-object/from16 v27, v13

    move-object v13, v5

    move-object/from16 v28, v14

    move-object/from16 v14, v16

    move-object/from16 v29, v15

    .end local v15    # "url":Ljava/lang/String;
    .local v29, "url":Ljava/lang/String;
    move-object/from16 v15, v17

    move-object/from16 v16, v20

    move-object/from16 v17, v21

    move/from16 v18, v23

    move-object/from16 v19, v24

    move-object/from16 v20, v6

    move-object/from16 v21, v25

    invoke-direct/range {v7 .. v21}, Lcom/sec/internal/ims/im/DownloadFileTask$DownloadRequest;-><init>(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Network;ZLjava/lang/String;Ljava/util/Map;Lcom/sec/internal/ims/im/DownloadFileTask$DownloadTaskCallback;)V

    move-object/from16 v7, v27

    aput-object v22, v7, v26

    .line 6276
    move-object/from16 v8, v28

    invoke-virtual {v1, v8, v7}, Lcom/sec/internal/ims/im/DownloadFileTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 6301
    return-void
.end method

.method private getContext()Landroid/content/Context;
    .locals 1

    .line 606
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v0}, Lcom/sec/internal/ims/im/IGetter;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method private getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 3
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 5698
    if-eqz p1, :cond_1

    .line 5699
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5700
    .local v1, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5701
    return-object v1

    .line 5703
    .end local v1    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_0
    goto :goto_0

    .line 5705
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getImSessionInfoByMessageId(I)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 4
    .param p1, "msgId"    # I

    .line 5788
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5789
    .local v1, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mReceivedMessageIds:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5790
    return-object v1

    .line 5792
    .end local v1    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_0
    goto :goto_0

    .line 5793
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getImSessionStopReason()Lcom/sec/internal/ims/im/ImSessionStopReason;
    .locals 1

    .line 896
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mStopReason:Lcom/sec/internal/ims/im/ImSessionStopReason;

    return-object v0
.end method

.method private getLatestActiveImSessionInfo()Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 4

    .line 5748
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5749
    .local v1, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-eq v2, v3, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-eq v2, v3, :cond_0

    .line 5751
    return-object v1

    .line 5753
    .end local v1    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_0
    goto :goto_0

    .line 5754
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getParticipantsNetworkPreferredUri(Ljava/util/Set;)Ljava/util/Set;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 4087
    .local p1, "list":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 4088
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 4090
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 4092
    .local v1, "listToUse":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/util/ImsUri;

    .line 4093
    .local v3, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache()Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v4

    .line 4094
    .local v4, "cacheList":Lcom/sec/internal/ims/options/CapabilitiesCache;
    if-nez v4, :cond_0

    .line 4095
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v6, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v5, v6, v3}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4096
    goto :goto_0

    .line 4099
    :cond_0
    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v5

    .line 4100
    .local v5, "caps":Lcom/sec/ims/options/Capabilities;
    if-nez v5, :cond_1

    .line 4101
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v7, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v6, v7, v3}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 4103
    :cond_1
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->getPAssertedId()Ljava/util/List;

    move-result-object v6

    .line 4105
    .local v6, "identities":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v7, 0x0

    .line 4106
    .local v7, "domain":Ljava/lang/String;
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/util/ImsUri;

    .line 4107
    .local v9, "remoteUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v10

    sget-object v11, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v10, v11, :cond_2

    .line 4108
    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->getHost()Ljava/lang/String;

    move-result-object v7

    .line 4109
    goto :goto_2

    .line 4111
    .end local v9    # "remoteUri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    goto :goto_1

    .line 4113
    :cond_3
    :goto_2
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v9, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v8, v9, v3, v7}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4116
    .end local v3    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "cacheList":Lcom/sec/internal/ims/options/CapabilitiesCache;
    .end local v5    # "caps":Lcom/sec/ims/options/Capabilities;
    .end local v6    # "identities":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v7    # "domain":Ljava/lang/String;
    :goto_3
    goto :goto_0

    .line 4118
    :cond_4
    return-object v1
.end method

.method private getPendingSessionInfoByType(Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 4
    .param p1, "type"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    .line 5803
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5804
    .local v1, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v2, v3, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    if-ne v2, p1, :cond_0

    .line 5806
    return-object v1

    .line 5808
    .end local v1    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_0
    goto :goto_0

    .line 5809
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1

    .line 6042
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v0}, Lcom/sec/internal/ims/im/IGetter;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    return-object v0
.end method

.method private getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 1
    .param p1, "phoneId"    # I

    .line 6052
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/im/IGetter;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    return-object v0
.end method

.method private handleAcceptSession(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V
    .locals 8
    .param p1, "info"    # Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5605
    if-eqz p1, :cond_2

    .line 5606
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->acquireWakeLock(Ljava/lang/Object;)V

    .line 5608
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionType:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$SessionType;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 5610
    .local v0, "isSnF":Z
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    iput-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 5611
    new-instance v7, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    .line 5612
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getUserAlias()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    .line 5613
    if-eqz v0, :cond_1

    const/16 v1, 0x3f3

    goto :goto_1

    :cond_1
    const/16 v1, 0x3f1

    :goto_1
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    move-object v1, v7

    move v5, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/im/event/AcceptImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ZLandroid/os/Message;)V

    .line 5614
    .local v1, "acceptParams":Lcom/sec/internal/ims/im/event/AcceptImSessionParams;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->acceptImSession(Lcom/sec/internal/ims/im/event/AcceptImSessionParams;)V

    .line 5616
    .end local v0    # "isSnF":Z
    .end local v1    # "acceptParams":Lcom/sec/internal/ims/im/event/AcceptImSessionParams;
    :cond_2
    return-void
.end method

.method private handleCloseAllSession(Lcom/sec/internal/ims/im/ImSessionStopReason;)V
    .locals 4
    .param p1, "closeReason"    # Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 5685
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 5686
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/event/ImSessionInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5687
    .local v2, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v3, p1}, Lcom/sec/internal/ims/im/ImSession;->handleCloseSession(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 5688
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    goto :goto_0

    .line 5689
    :cond_0
    return-void
.end method

.method private handleCloseSession(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V
    .locals 5
    .param p1, "rawHandle"    # Ljava/lang/Object;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 5625
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    .line 5626
    .local v0, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iput-object p2, p0, Lcom/sec/internal/ims/im/ImSession;->mStopReason:Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 5627
    if-eqz v0, :cond_4

    .line 5628
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleCloseSession, info.mState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5629
    sget-object v1, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    iget-object v2, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/16 v2, 0x3f7

    packed-switch v1, :pswitch_data_0

    .line 5672
    goto/16 :goto_1

    .line 5664
    :pswitch_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/16 v3, 0x40b

    iget-object v4, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 5666
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 5667
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    new-instance v3, Lcom/sec/internal/ims/im/event/StopImSessionParams;

    iget-object v4, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    .line 5668
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-direct {v3, v4, p2, v2}, Lcom/sec/internal/ims/im/event/StopImSessionParams;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;Landroid/os/Message;)V

    .line 5667
    invoke-interface {v1, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->stopImSession(Lcom/sec/internal/ims/im/event/StopImSessionParams;)V

    .line 5669
    goto/16 :goto_1

    .line 5650
    :pswitch_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v1

    if-nez v1, :cond_0

    .line 5651
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 5652
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 5653
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->updateSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 5656
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 5657
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    new-instance v3, Lcom/sec/internal/ims/im/event/StopImSessionParams;

    iget-object v4, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    .line 5658
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-direct {v3, v4, p2, v2}, Lcom/sec/internal/ims/im/event/StopImSessionParams;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;Landroid/os/Message;)V

    .line 5657
    invoke-interface {v1, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->stopImSession(Lcom/sec/internal/ims/im/event/StopImSessionParams;)V

    .line 5659
    goto :goto_1

    .line 5637
    :pswitch_2
    new-instance v1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    iget-object v3, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 5639
    .local v1, "params":Lcom/sec/internal/ims/im/event/RejectImSessionParams;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-nez v2, :cond_1

    .line 5640
    sget-object v2, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    goto :goto_0

    .line 5641
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    if-ne p2, v2, :cond_2

    .line 5642
    sget-object v2, Lcom/sec/internal/ims/im/ImSessionRejectReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    goto :goto_0

    .line 5643
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/im/ImSessionStopReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    if-ne p2, v2, :cond_3

    .line 5644
    sget-object v2, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    iput-object v2, v1, Lcom/sec/internal/ims/im/event/RejectImSessionParams;->mSessionRejectReason:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 5646
    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 5647
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5648
    goto :goto_1

    .line 5633
    .end local v1    # "params":Lcom/sec/internal/ims/im/event/RejectImSessionParams;
    :pswitch_3
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5634
    goto :goto_1

    .line 5675
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleCloseSession cannot find ImSessionInfo with rawHandle : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5677
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private handlePendingEvents()V
    .locals 2

    .line 6358
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handlePendingEvents: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingEvents:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6360
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingEvents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 6361
    .local v1, "msg":Landroid/os/Message;
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 6362
    .end local v1    # "msg":Landroid/os/Message;
    goto :goto_0

    .line 6363
    :cond_0
    return-void
.end method

.method private handleRequestTimeout()V
    .locals 4

    .line 6338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleRequestTimeout: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6339
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 6340
    .local v1, "msg":Landroid/os/Message;
    iget v2, v1, Landroid/os/Message;->what:I

    const/16 v3, 0x413

    if-eq v2, v3, :cond_0

    .line 6347
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleRequestTimeout: Unexpected event "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    goto :goto_1

    .line 6342
    :cond_0
    iget-object v2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    .line 6343
    .local v2, "leader":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v3, Lcom/sec/internal/ims/im/ImErrorReason;->ENGINE_ERROR:Lcom/sec/internal/ims/im/ImErrorReason;

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->onChangeGroupChatLeaderFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 6344
    nop

    .line 6350
    .end local v1    # "msg":Landroid/os/Message;
    .end local v2    # "leader":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :goto_1
    goto :goto_0

    .line 6352
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 6354
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->handlePendingEvents()V

    .line 6355
    return-void
.end method

.method private handleUploadedFileFallback(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 6303
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    iget v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getUploadedFileFallbackSLMTech()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/16 v1, 0x9

    if-eq v0, v1, :cond_1

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 6311
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->NONE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 6312
    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 6311
    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto :goto_0

    .line 6308
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->attachSlmFile()V

    .line 6309
    goto :goto_0

    .line 6305
    :cond_2
    const/16 v0, 0x418

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 6306
    nop

    .line 6316
    :goto_0
    return-void
.end method

.method private hasActiveImSessionInfo()Z
    .locals 1

    .line 5763
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getLatestActiveImSessionInfo()Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hasImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Z
    .locals 3
    .param p1, "state"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 5773
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5774
    .local v1, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v2, p1, :cond_0

    .line 5775
    const/4 v0, 0x1

    return v0

    .line 5777
    .end local v1    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_0
    goto :goto_0

    .line 5778
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private initState()V
    .locals 3

    .line 1172
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->addState(Lcom/sec/internal/ims/util/State;)V

    .line 1173
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInitialState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 1174
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mStartingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 1175
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 1176
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosingState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mDefaultState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 1177
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedState:Lcom/sec/internal/ims/util/State;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mInitialState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V

    .line 1178
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInitialState:Lcom/sec/internal/ims/util/State;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->setInitialState(Lcom/sec/internal/ims/util/State;)V

    .line 1179
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->start()V

    .line 1181
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDetailedStateMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mInitialState:Lcom/sec/internal/ims/util/State;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->INITIAL:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1182
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDetailedStateMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mStartingState:Lcom/sec/internal/ims/util/State;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->STARTING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1183
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDetailedStateMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedState:Lcom/sec/internal/ims/util/State;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1184
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDetailedStateMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosingState:Lcom/sec/internal/ims/util/State;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSING:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1185
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDetailedStateMap:Ljava/util/Map;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedState:Lcom/sec/internal/ims/util/State;

    sget-object v2, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1186
    return-void
.end method

.method private isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z
    .locals 2
    .param p1, "state"    # Lcom/sec/internal/ims/im/ChatData$State;

    .line 679
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatStateId()I

    move-result v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData$State;->getId()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isFirstMessageInStart(Ljava/lang/String;)Z
    .locals 2
    .param p1, "body"    # Ljava/lang/String;

    .line 5519
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->isFirstMsgInvite()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isFirstMsgInvite(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5520
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "firstmsg_groupchat_invite"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 5521
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "use_msrp"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 5519
    :goto_0
    return v0
.end method

.method private isMsgFallbackSupported()Z
    .locals 2

    .line 6087
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NETWORK_INTERWORKING:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isMsgRevocationSupported()Z
    .locals 2

    .line 6091
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->MESSAGE_REVOCATION:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isRespondDisplay()Z
    .locals 1

    .line 1713
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getRespondDisplay()Z

    move-result v0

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

.method private isSessionTimeoutRequired()Z
    .locals 2

    .line 5560
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5561
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 5562
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getServiceId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 5560
    :goto_1
    return v0
.end method

.method private isSessionTimeoutSupported()Z
    .locals 1

    .line 5530
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getTimerIdle()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isSessionTimeoutRequired()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isVoluntaryDeparture()Z
    .locals 1

    .line 5998
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_VOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$processPendingFtHttp$1(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/MessageBase;)I
    .locals 7
    .param p0, "m1"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p1, "m2"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1775
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 1776
    .local v0, "value":J
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-nez v4, :cond_1

    .line 1777
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    if-ge v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    return v5

    .line 1779
    :cond_1
    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    goto :goto_1

    :cond_2
    move v5, v6

    :goto_1
    return v5
.end method

.method static synthetic lambda$processPendingNotifications$2(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/MessageBase;)I
    .locals 7
    .param p0, "m1"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p1, "m2"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1800
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 1801
    .local v0, "value":J
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-nez v4, :cond_1

    .line 1802
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    if-ge v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    return v5

    .line 1804
    :cond_1
    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    goto :goto_1

    :cond_2
    move v5, v6

    :goto_1
    return v5
.end method

.method static synthetic lambda$readMessages$0(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/MessageBase;)I
    .locals 7
    .param p0, "m1"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p1, "m2"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1613
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 1614
    .local v0, "value":J
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-nez v4, :cond_1

    .line 1615
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    if-ge v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    return v5

    .line 1617
    :cond_1
    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    goto :goto_1

    :cond_2
    move v5, v6

    :goto_1
    return v5
.end method

.method private needToNotifyParticipantUpdates(Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;)Z
    .locals 3
    .param p1, "state"    # Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    .line 2545
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 2546
    .local v0, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 2547
    return v1

    .line 2550
    :cond_0
    const-string v2, "check_participant_of_partial_state"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;->PARTIAL:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    if-ne p1, v2, :cond_1

    .line 2552
    return v1

    .line 2554
    :cond_1
    const-string v1, "notify_participant_updates"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method private onAcceptSessionDone(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 4255
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4256
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 4257
    .local v1, "acceptResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onAcceptSessionDone : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4258
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    .line 4259
    .local v2, "error":Lcom/sec/internal/ims/im/ImError;
    sget-object v3, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v3, :cond_0

    .line 4261
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->startSessionEstablishmentTimer(Ljava/lang/Object;)V

    goto :goto_0

    .line 4263
    :cond_0
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 4264
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->hasActiveImSessionInfo()Z

    move-result v3

    if-nez v3, :cond_1

    .line 4265
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-direct {p0, v1, v3}, Lcom/sec/internal/ims/im/ImSession;->FailCurrentMessages(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 4267
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 4270
    :goto_0
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->releaseWakeLock(Ljava/lang/Object;)V

    .line 4271
    return-void
.end method

.method private onCloseSessionDone(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 4279
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4280
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/StopImSessionResult;

    .line 4281
    .local v1, "result":Lcom/sec/internal/ims/im/event/StopImSessionResult;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onCloseSessionDone : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4282
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/StopImSessionResult;->mError:Lcom/sec/internal/ims/im/ImError;

    .line 4283
    .local v2, "imError":Lcom/sec/internal/ims/im/ImError;
    iget-object v3, v1, Lcom/sec/internal/ims/im/event/StopImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v3

    .line 4284
    .local v3, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v3, :cond_5

    .line 4285
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v4

    if-nez v4, :cond_4

    .line 4286
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->hasActiveImSessionInfo()Z

    move-result v4

    if-nez v4, :cond_3

    .line 4287
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getImSessionStopReason()Lcom/sec/internal/ims/im/ImSessionStopReason;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImSessionStopReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    if-ne v4, v5, :cond_0

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    .line 4288
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    const/4 v5, 0x0

    .line 4289
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->isFirstMessageInStart(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 4290
    const-string v4, "Retry when MSRP is not respond"

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4291
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->RetryCurrentMessages()V

    goto :goto_1

    .line 4294
    :cond_0
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    sget-object v5, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-ne v4, v5, :cond_1

    .line 4295
    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    .local v4, "r":Lcom/sec/internal/ims/im/event/Result;
    goto :goto_0

    .line 4296
    .end local v4    # "r":Lcom/sec/internal/ims/im/event/Result;
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getImSessionStopReason()Lcom/sec/internal/ims/im/ImSessionStopReason;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImSessionStopReason;->NO_RESPONSE:Lcom/sec/internal/ims/im/ImSessionStopReason;

    if-ne v4, v5, :cond_2

    .line 4297
    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->NETWORK_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    .restart local v4    # "r":Lcom/sec/internal/ims/im/event/Result;
    goto :goto_0

    .line 4299
    .end local v4    # "r":Lcom/sec/internal/ims/im/event/Result;
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-static {v2, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v4

    .line 4301
    .restart local v4    # "r":Lcom/sec/internal/ims/im/event/Result;
    :goto_0
    iget-object v5, v1, Lcom/sec/internal/ims/im/event/StopImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v5, v4}, Lcom/sec/internal/ims/im/ImSession;->FailCurrentMessages(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 4304
    .end local v4    # "r":Lcom/sec/internal/ims/im/event/Result;
    :cond_3
    :goto_1
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_4

    .line 4305
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_LOCAL:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 4308
    :cond_4
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    goto :goto_2

    .line 4310
    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCloseSessionDone : unknown rawHandle="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lcom/sec/internal/ims/im/event/StopImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4312
    :goto_2
    return-void
.end method

.method private onConferenceInfoUpdated(Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V
    .locals 28
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    .line 2564
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 2565
    .local v2, "addedParticipants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 2566
    .local v3, "joinedParticipants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 2567
    .local v4, "leftParticipants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 2568
    .local v5, "kickedOutParticipants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/internal/ims/im/ImParticipant;Ljava/util/Date;>;"
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 2569
    .local v6, "insertedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 2570
    .local v7, "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 2579
    .local v8, "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    const/4 v9, 0x0

    .line 2580
    .local v9, "isLeaderChange":Z
    const/4 v10, 0x0

    .line 2581
    .local v10, "leaderParticipants":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    if-eqz v11, :cond_0

    .line 2582
    iget-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    goto :goto_0

    .line 2583
    :cond_0
    iget-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getOwnPhoneNum()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    invoke-virtual {v11, v12, v13}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    :goto_0
    nop

    .line 2585
    .local v11, "ownUri":Lcom/sec/ims/util/ImsUri;
    iget v12, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v12}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v12

    .line 2586
    .local v12, "mnoStrategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    iget-object v13, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mParticipantsInfo:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const-string v15, "notify_participant_updates"

    if-eqz v14, :cond_20

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;

    .line 2587
    .local v14, "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    if-eqz v14, :cond_1f

    move-object/from16 v16, v13

    iget-object v13, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    if-eqz v13, :cond_1e

    .line 2588
    sget-object v13, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v17, v10

    .end local v10    # "leaderParticipants":Ljava/lang/String;
    .local v17, "leaderParticipants":Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v9

    .end local v9    # "isLeaderChange":Z
    .local v18, "isLeaderChange":Z
    const-string v9, "onConferenceInfoUpdated : "

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v13, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2589
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v10, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    iput-object v9, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    .line 2591
    iget-boolean v9, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsOwn:Z

    if-nez v9, :cond_1a

    iget-object v9, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v9, v11}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    move-object/from16 v25, v11

    goto/16 :goto_b

    .line 2611
    :cond_1
    iget-object v9, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImSession;->getParticipant(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImParticipant;

    move-result-object v9

    .line 2612
    .local v9, "participant":Lcom/sec/internal/ims/im/ImParticipant;
    nop

    .line 2613
    invoke-static {v14, v9}, Lcom/sec/internal/ims/translate/TranslatorCollection;->translateEngineParticipantInfo(Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;Lcom/sec/internal/ims/im/ImParticipant;)Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v10

    .line 2614
    .local v10, "status":Lcom/sec/internal/ims/im/ImParticipant$Status;
    if-nez v9, :cond_6

    .line 2616
    sget-object v13, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v10, v13, :cond_3

    sget-object v13, Lcom/sec/internal/ims/im/ImParticipant$Status;->TO_INVITE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v13, :cond_2

    goto :goto_2

    .line 2634
    :cond_2
    const-string v13, "Participant doesn\'t exist, nor status is connected/pending...ignore"

    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    move-object/from16 v25, v11

    goto/16 :goto_d

    .line 2618
    :cond_3
    :goto_2
    sget-object v13, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    .line 2619
    .local v13, "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    move-object/from16 v25, v11

    .end local v11    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .local v25, "ownUri":Lcom/sec/ims/util/ImsUri;
    iget-boolean v11, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsChairman:Z

    if-eqz v11, :cond_4

    .line 2620
    sget-object v11, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    .line 2621
    .end local v13    # "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    .local v11, "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    iget-object v13, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    move-object/from16 v19, v11

    .end local v11    # "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    .local v19, "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    iget-object v11, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v11}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v13, v0, v11}, Lcom/sec/internal/ims/im/ImSessionListener;->onGroupChatLeaderChanged(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 2622
    iget-object v11, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v11}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mLeaderParticipants:Ljava/lang/String;

    move-object/from16 v13, v19

    .line 2625
    .end local v19    # "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    .restart local v13    # "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    :cond_4
    new-instance v11, Lcom/sec/internal/ims/im/ImParticipant;

    iget-object v1, v0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    move-object/from16 v26, v8

    .end local v8    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .local v26, "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v8, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    move-object/from16 v27, v7

    .end local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .local v27, "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    move-object/from16 v19, v11

    move-object/from16 v20, v1

    move-object/from16 v21, v10

    move-object/from16 v22, v13

    move-object/from16 v23, v8

    move-object/from16 v24, v7

    invoke-direct/range {v19 .. v24}, Lcom/sec/internal/ims/im/ImParticipant;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant$Status;Lcom/sec/internal/ims/im/ImParticipant$Type;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    move-object v1, v11

    .line 2627
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-interface {v6, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2629
    invoke-interface {v12, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v7, :cond_5

    .line 2631
    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mJoiningTime:Ljava/util/Date;

    invoke-interface {v2, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2633
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    .end local v13    # "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    :cond_5
    move-object/from16 v8, v26

    move-object/from16 v7, v27

    goto/16 :goto_d

    .line 2637
    .end local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .end local v26    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .end local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v8    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .local v11, "ownUri":Lcom/sec/ims/util/ImsUri;
    :cond_6
    move-object/from16 v27, v7

    move-object/from16 v26, v8

    move-object/from16 v25, v11

    .end local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .end local v8    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .end local v11    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .restart local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .restart local v26    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v1

    .line 2638
    .local v1, "prevStatus":Lcom/sec/internal/ims/im/ImParticipant$Status;
    sget-object v7, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " prevStatus="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " status="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2639
    if-eqz v10, :cond_14

    if-eq v1, v10, :cond_14

    .line 2641
    invoke-interface {v12, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "display_invited_systemmessage"

    if-eqz v7, :cond_8

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v7, :cond_8

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->INITIAL:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_7

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->TO_INVITE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_7

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v1, v7, :cond_8

    .line 2646
    invoke-interface {v12, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_8

    .line 2647
    :cond_7
    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mJoiningTime:Ljava/util/Date;

    invoke-interface {v3, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2650
    :cond_8
    invoke-interface {v12, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUserElemState:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    sget-object v11, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;->DELETED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    if-ne v7, v11, :cond_a

    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionReason:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    sget-object v11, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;->BOOTED:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceDisconnectionReason;

    if-ne v7, v11, :cond_a

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_9

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->PENDING:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_9

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v1, v7, :cond_a

    .line 2656
    invoke-interface {v12, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 2657
    :cond_9
    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionTime:Ljava/util/Date;

    invoke-interface {v5, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 2659
    :cond_a
    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUserElemState:Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;

    invoke-direct {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->needToNotifyParticipantUpdates(Lcom/sec/internal/ims/im/ImConferenceParticipantInfo$ImConferenceUserElemState;)Z

    move-result v7

    if-eqz v7, :cond_c

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v7, :cond_c

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_b

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->GONE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_b

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->PENDING:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_b

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v1, v7, :cond_c

    .line 2665
    invoke-interface {v12, v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 2666
    :cond_b
    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionTime:Ljava/util/Date;

    invoke-interface {v4, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2669
    :cond_c
    :goto_3
    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->FAILED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v7, :cond_d

    iget-object v7, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDisconnectionCause:Lcom/sec/internal/ims/im/ImError;

    sget-object v8, Lcom/sec/internal/ims/im/ImError;->REMOTE_USER_INVALID:Lcom/sec/internal/ims/im/ImError;

    if-ne v7, v8, :cond_d

    .line 2671
    const-string v7, "invitation has failed with 404. update capability"

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2672
    sget-object v7, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    invoke-direct {v0, v9, v7}, Lcom/sec/internal/ims/im/ImSession;->triggerCapability(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/ims/options/CapabilityRefreshType;)V

    .line 2675
    :cond_d
    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v10, v7, :cond_13

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->FAILED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v7, :cond_e

    .line 2677
    const-string/jumbo v7, "remove_failed_participant_groupchat"

    invoke-interface {v12, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e

    move-object/from16 v7, v27

    goto :goto_6

    .line 2680
    :cond_e
    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->TO_INVITE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v10, v7, :cond_12

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v7, :cond_10

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_f

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->PENDING:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_f

    goto :goto_5

    :cond_f
    :goto_4
    move-object/from16 v8, v26

    move-object/from16 v7, v27

    goto :goto_7

    :cond_10
    :goto_5
    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->GONE:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-ne v10, v7, :cond_11

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_11

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->PENDING:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v1, v7, :cond_11

    goto :goto_4

    .line 2689
    :cond_11
    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/im/ImParticipant;->setStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    .line 2690
    move-object/from16 v7, v27

    .end local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v8, v26

    goto :goto_7

    .line 2680
    .end local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :cond_12
    move-object/from16 v7, v27

    .end local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    move-object/from16 v8, v26

    goto :goto_7

    .line 2675
    .end local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :cond_13
    move-object/from16 v7, v27

    .line 2678
    .end local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :goto_6
    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/im/ImParticipant;->setStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    .line 2679
    move-object/from16 v8, v26

    .end local v26    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v8    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 2639
    .end local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .end local v8    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v26    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :cond_14
    move-object/from16 v8, v26

    move-object/from16 v7, v27

    .line 2694
    .end local v26    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .end local v27    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v7    # "updatedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v8    # "deletedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :goto_7
    iget-boolean v11, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsChairman:Z

    if-eqz v11, :cond_15

    .line 2695
    sget-object v11, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    goto :goto_8

    :cond_15
    sget-object v11, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    .line 2696
    .local v11, "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    :goto_8
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant;->getType()Lcom/sec/internal/ims/im/ImParticipant$Type;

    move-result-object v13

    if-eq v11, v13, :cond_16

    .line 2697
    const/4 v13, 0x1

    .line 2698
    .end local v18    # "isLeaderChange":Z
    .local v13, "isLeaderChange":Z
    const-string v15, "onConferenceInfoUpdated, isLeaderChange=true."

    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2699
    invoke-virtual {v9, v11}, Lcom/sec/internal/ims/im/ImParticipant;->setType(Lcom/sec/internal/ims/im/ImParticipant$Type;)V

    .line 2700
    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2701
    sget-object v15, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    if-ne v11, v15, :cond_17

    .line 2702
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v17, v15

    .end local v17    # "leaderParticipants":Ljava/lang/String;
    .local v15, "leaderParticipants":Ljava/lang/String;
    goto :goto_9

    .line 2696
    .end local v13    # "isLeaderChange":Z
    .end local v15    # "leaderParticipants":Ljava/lang/String;
    .restart local v17    # "leaderParticipants":Ljava/lang/String;
    .restart local v18    # "isLeaderChange":Z
    :cond_16
    move/from16 v13, v18

    .line 2706
    .end local v18    # "isLeaderChange":Z
    .restart local v13    # "isLeaderChange":Z
    :cond_17
    :goto_9
    iget-object v15, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_18

    iget-object v15, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    .line 2707
    move-object/from16 v19, v1

    .end local v1    # "prevStatus":Lcom/sec/internal/ims/im/ImParticipant$Status;
    .local v19, "prevStatus":Lcom/sec/internal/ims/im/ImParticipant$Status;
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 2708
    iget-object v1, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    invoke-virtual {v9, v1}, Lcom/sec/internal/ims/im/ImParticipant;->setUserAlias(Ljava/lang/String;)V

    .line 2709
    invoke-interface {v7, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2710
    iget-object v1, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v15, v0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v1, v15, v9}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantAliasUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V

    goto :goto_a

    .line 2706
    .end local v19    # "prevStatus":Lcom/sec/internal/ims/im/ImParticipant$Status;
    .restart local v1    # "prevStatus":Lcom/sec/internal/ims/im/ImParticipant$Status;
    :cond_18
    move-object/from16 v19, v1

    .line 2714
    .end local v1    # "prevStatus":Lcom/sec/internal/ims/im/ImParticipant$Status;
    .end local v9    # "participant":Lcom/sec/internal/ims/im/ImParticipant;
    .end local v10    # "status":Lcom/sec/internal/ims/im/ImParticipant$Status;
    .end local v11    # "type":Lcom/sec/internal/ims/im/ImParticipant$Type;
    .end local v14    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    :cond_19
    :goto_a
    move v9, v13

    move-object/from16 v10, v17

    goto/16 :goto_e

    .line 2591
    .end local v13    # "isLeaderChange":Z
    .end local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .local v11, "ownUri":Lcom/sec/ims/util/ImsUri;
    .restart local v14    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    .restart local v18    # "isLeaderChange":Z
    :cond_1a
    move-object/from16 v25, v11

    .line 2592
    .end local v11    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .restart local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    :goto_b
    sget-object v1, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    const-string v9, "onConferenceInfoUpdated, is own"

    invoke-static {v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2593
    if-eqz v12, :cond_1c

    const-string/jumbo v1, "uri_update"

    invoke-interface {v12, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 2594
    iget-boolean v1, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mIsChairman:Z

    if-eqz v1, :cond_1c

    .line 2595
    iget-object v1, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2596
    .end local v17    # "leaderParticipants":Ljava/lang/String;
    .local v1, "leaderParticipants":Ljava/lang/String;
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mLeaderParticipants:Ljava/lang/String;

    if-nez v9, :cond_1b

    .line 2597
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v10, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v0, v10}, Lcom/sec/internal/ims/im/ImSessionListener;->onGroupChatLeaderInformed(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    .line 2598
    iget-object v9, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v9}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mLeaderParticipants:Ljava/lang/String;

    .line 2602
    :cond_1b
    move-object v10, v1

    goto :goto_c

    .end local v1    # "leaderParticipants":Ljava/lang/String;
    .restart local v17    # "leaderParticipants":Ljava/lang/String;
    :cond_1c
    move-object/from16 v10, v17

    .end local v17    # "leaderParticipants":Ljava/lang/String;
    .local v10, "leaderParticipants":Ljava/lang/String;
    :goto_c
    iget-object v1, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1d

    iget-object v1, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 2603
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ChatData;->getOwnGroupAlias()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 2604
    sget-object v1, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onConferenceInfoUpdated, old ownGroupAlias= "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 2605
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ChatData;->getOwnGroupAlias()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", new DispName="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 2604
    invoke-static {v1, v9}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2606
    iget-object v1, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    iget-object v9, v14, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mDispName:Ljava/lang/String;

    invoke-virtual {v1, v9}, Lcom/sec/internal/ims/im/ChatData;->updateOwnGroupAlias(Ljava/lang/String;)V

    .line 2586
    .end local v14    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    :cond_1d
    move-object/from16 v1, p1

    move-object/from16 v13, v16

    move/from16 v9, v18

    move-object/from16 v11, v25

    goto/16 :goto_1

    .line 2587
    .end local v18    # "isLeaderChange":Z
    .end local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .local v9, "isLeaderChange":Z
    .restart local v11    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .restart local v14    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    :cond_1e
    move/from16 v18, v9

    move-object/from16 v17, v10

    move-object/from16 v25, v11

    goto :goto_d

    :cond_1f
    move/from16 v18, v9

    move-object/from16 v17, v10

    move-object/from16 v25, v11

    move-object/from16 v16, v13

    .line 2714
    .end local v9    # "isLeaderChange":Z
    .end local v10    # "leaderParticipants":Ljava/lang/String;
    .end local v11    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .end local v14    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    .restart local v17    # "leaderParticipants":Ljava/lang/String;
    .restart local v18    # "isLeaderChange":Z
    .restart local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    :goto_d
    move-object/from16 v10, v17

    move/from16 v9, v18

    .end local v17    # "leaderParticipants":Ljava/lang/String;
    .end local v18    # "isLeaderChange":Z
    .restart local v9    # "isLeaderChange":Z
    .restart local v10    # "leaderParticipants":Ljava/lang/String;
    :goto_e
    move-object/from16 v1, p1

    move-object/from16 v13, v16

    move-object/from16 v11, v25

    goto/16 :goto_1

    .line 2720
    .end local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .restart local v11    # "ownUri":Lcom/sec/ims/util/ImsUri;
    :cond_20
    move/from16 v18, v9

    move-object/from16 v17, v10

    move-object/from16 v25, v11

    .end local v9    # "isLeaderChange":Z
    .end local v10    # "leaderParticipants":Ljava/lang/String;
    .end local v11    # "ownUri":Lcom/sec/ims/util/ImsUri;
    .restart local v17    # "leaderParticipants":Ljava/lang/String;
    .restart local v18    # "isLeaderChange":Z
    .restart local v25    # "ownUri":Lcom/sec/ims/util/ImsUri;
    move-object/from16 v1, p1

    iget-object v9, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mConferenceInfoType:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    sget-object v10, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;->FULL:Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent$ImConferenceInfoType;

    if-ne v9, v10, :cond_26

    .line 2721
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_26

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/ImParticipant;

    .line 2722
    .local v10, "participant":Lcom/sec/internal/ims/im/ImParticipant;
    const/4 v13, 0x1

    .line 2723
    .local v13, "isAbsent":Z
    iget-object v14, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mParticipantsInfo:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_10
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_23

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v11, v16

    check-cast v11, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;

    .line 2724
    .local v11, "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v16

    if-eqz v16, :cond_21

    move-object/from16 v16, v9

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    move/from16 v20, v13

    .end local v13    # "isAbsent":Z
    .local v20, "isAbsent":Z
    iget-object v13, v11, Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;->mUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v9, v13}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_22

    .line 2725
    const/4 v13, 0x0

    .line 2726
    .end local v20    # "isAbsent":Z
    .restart local v13    # "isAbsent":Z
    move/from16 v20, v13

    goto :goto_11

    .line 2724
    :cond_21
    move-object/from16 v16, v9

    move/from16 v20, v13

    .line 2728
    .end local v11    # "info":Lcom/sec/internal/ims/im/ImConferenceParticipantInfo;
    .end local v13    # "isAbsent":Z
    .restart local v20    # "isAbsent":Z
    :cond_22
    move-object/from16 v9, v16

    move/from16 v13, v20

    goto :goto_10

    .line 2723
    .end local v20    # "isAbsent":Z
    .restart local v13    # "isAbsent":Z
    :cond_23
    move-object/from16 v16, v9

    move/from16 v20, v13

    .line 2729
    .end local v13    # "isAbsent":Z
    .restart local v20    # "isAbsent":Z
    :goto_11
    if-eqz v20, :cond_25

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v9

    sget-object v11, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    if-eq v9, v11, :cond_25

    .line 2730
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onConferenceInfoUpdated, "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " is absent from updated full list."

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2731
    invoke-interface {v12, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_24

    .line 2732
    const/4 v9, 0x0

    invoke-interface {v4, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2734
    :cond_24
    sget-object v9, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v10, v9}, Lcom/sec/internal/ims/im/ImParticipant;->setStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    .line 2735
    invoke-interface {v8, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2737
    .end local v10    # "participant":Lcom/sec/internal/ims/im/ImParticipant;
    .end local v20    # "isAbsent":Z
    :cond_25
    move-object/from16 v9, v16

    goto/16 :goto_f

    .line 2740
    :cond_26
    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_27

    .line 2741
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v9, v0, v6}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsInserted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 2743
    :cond_27
    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_28

    .line 2744
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v9, v0, v7}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsUpdated(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 2746
    :cond_28
    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_29

    .line 2747
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v9, v0, v8}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsDeleted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 2748
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_29

    .line 2749
    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImSession;->setSessionUri(Lcom/sec/ims/util/ImsUri;)V

    .line 2752
    :cond_29
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2a

    .line 2753
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v9, v0, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onNotifyParticipantsAdded(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V

    .line 2755
    :cond_2a
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2b

    .line 2756
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v9, v0, v3}, Lcom/sec/internal/ims/im/ImSessionListener;->onNotifyParticipantsJoined(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V

    .line 2758
    :cond_2b
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2c

    .line 2759
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v9, v0, v4}, Lcom/sec/internal/ims/im/ImSessionListener;->onNotifyParticipantsLeft(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V

    .line 2761
    :cond_2c
    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2d

    .line 2762
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v9, v0, v5}, Lcom/sec/internal/ims/im/ImSessionListener;->onNotifyParticipantsKickedOut(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Map;)V

    .line 2765
    :cond_2d
    if-eqz v18, :cond_2e

    invoke-static/range {v17 .. v17}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2e

    .line 2766
    move-object/from16 v10, v17

    .end local v17    # "leaderParticipants":Ljava/lang/String;
    .local v10, "leaderParticipants":Ljava/lang/String;
    iput-object v10, v0, Lcom/sec/internal/ims/im/ImSession;->mLeaderParticipants:Ljava/lang/String;

    .line 2767
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mLeaderParticipants:Ljava/lang/String;

    invoke-interface {v9, v0, v11}, Lcom/sec/internal/ims/im/ImSessionListener;->onGroupChatLeaderChanged(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V

    goto :goto_12

    .line 2765
    .end local v10    # "leaderParticipants":Ljava/lang/String;
    .restart local v17    # "leaderParticipants":Ljava/lang/String;
    :cond_2e
    move-object/from16 v10, v17

    .line 2770
    .end local v17    # "leaderParticipants":Ljava/lang/String;
    .restart local v10    # "leaderParticipants":Ljava/lang/String;
    :goto_12
    if-eqz v12, :cond_2f

    .line 2771
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v9

    iget-object v11, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    invoke-interface {v12, v9, v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isSubjectChanged(Lcom/sec/internal/ims/im/ImSubjectData;Lcom/sec/internal/ims/im/ImSubjectData;)Z

    move-result v9

    if-eqz v9, :cond_2f

    .line 2772
    sget-object v9, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "onConferenceInfoUpdated, event.mSubjectData= "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, ", mChatData.getSubjectData()= "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2773
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2772
    invoke-static {v9, v11}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2774
    iget-object v9, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImSession;->updateSubjectData(Lcom/sec/internal/ims/im/ImSubjectData;)V

    .line 2775
    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    iget-object v13, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mSubjectData:Lcom/sec/internal/ims/im/ImSubjectData;

    invoke-interface {v9, v11, v13}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatSubjectUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSubjectData;)V

    .line 2778
    :cond_2f
    iget-object v9, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    if-eqz v9, :cond_34

    if-eqz v12, :cond_34

    .line 2779
    const-string/jumbo v9, "update_im_icon"

    invoke-interface {v12, v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_34

    .line 2780
    sget-object v9, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "onConferenceInfoUpdated, event.mIconData= "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, ", mChatData.getIconData()= "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2781
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2780
    invoke-static {v9, v11}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2782
    iget-object v9, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    .line 2783
    .local v9, "iconData":Lcom/sec/internal/ims/im/ImIconData;
    if-eqz v9, :cond_33

    .line 2784
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImIconData;->getIconType()Lcom/sec/internal/ims/im/ImIconData$IconType;

    move-result-object v11

    sget-object v13, Lcom/sec/internal/ims/im/ImIconData$IconType;->ICON_TYPE_URI:Lcom/sec/internal/ims/im/ImIconData$IconType;

    if-ne v11, v13, :cond_33

    .line 2785
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImIconData;->getIconUri()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_33

    .line 2786
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v11

    if-eqz v11, :cond_32

    .line 2787
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImIconData;->getIconUri()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImIconData;->getIconUri()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_32

    .line 2788
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImIconData;->getIconLocation()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_30

    goto :goto_14

    .line 2791
    :cond_30
    new-instance v11, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImIconData;->getIconLocation()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2792
    .local v11, "file":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v13

    if-nez v13, :cond_31

    .line 2793
    invoke-direct {v0, v9}, Lcom/sec/internal/ims/im/ImSession;->downloadGroupIcon(Lcom/sec/internal/ims/im/ImIconData;)V

    goto :goto_13

    .line 2795
    :cond_31
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImIconData;->getIconLocation()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Lcom/sec/internal/ims/im/ImIconData;->setIconLocation(Ljava/lang/String;)V

    .line 2796
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImSession;->updateIconData(Lcom/sec/internal/ims/im/ImIconData;)V

    .line 2798
    .end local v11    # "file":Ljava/io/File;
    :goto_13
    goto :goto_15

    .line 2789
    :cond_32
    :goto_14
    invoke-direct {v0, v9}, Lcom/sec/internal/ims/im/ImSession;->downloadGroupIcon(Lcom/sec/internal/ims/im/ImIconData;)V

    goto :goto_15

    .line 2800
    :cond_33
    iget-object v11, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/im/ImSession;->updateIconData(Lcom/sec/internal/ims/im/ImIconData;)V

    .line 2801
    iget-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v13, v0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    iget-object v14, v1, Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;->mIconData:Lcom/sec/internal/ims/im/ImIconData;

    invoke-interface {v11, v13, v14}, Lcom/sec/internal/ims/im/ImSessionListener;->onGroupChatIconUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V

    .line 2804
    .end local v9    # "iconData":Lcom/sec/internal/ims/im/ImIconData;
    :cond_34
    :goto_15
    return-void
.end method

.method private onExpireDeliveryTimeout()V
    .locals 6

    .line 2811
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 2812
    .local v1, "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v2, v1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v2, :cond_1

    .line 2813
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/ImMessage;

    .line 2814
    .local v2, "imMsg":Lcom/sec/internal/ims/im/ImMessage;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v3, v4, :cond_0

    .line 2815
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v3, v4, :cond_1

    .line 2816
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onExpireDeliveryTimeout : sending failed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2817
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2816
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2818
    sget-object v3, Lcom/sec/internal/ims/im/ImError;->SESSION_DELIVERY_TIMEOUT:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 2819
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 2818
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/ImMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 2824
    .end local v1    # "m":Lcom/sec/internal/ims/im/MessageBase;
    .end local v2    # "imMsg":Lcom/sec/internal/ims/im/ImMessage;
    :cond_1
    goto :goto_0

    .line 2825
    :cond_2
    return-void
.end method

.method private onFileComplete(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 4
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 3240
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFileComplete: mProcessingFileTransfer size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    .line 3243
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mPendingFileTrasfer size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    .line 3244
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3242
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3246
    instance-of v0, p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v0, :cond_0

    .line 3247
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 3248
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v0, p0, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->onRequestSendMessage(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/MessageBase;)V

    .line 3249
    return-void

    .line 3252
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 3254
    .local v0, "isRemoved":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onFileComplete isRemoved: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " mProcessingFileTransfer size: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    .line 3255
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3254
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3257
    if-nez v0, :cond_1

    .line 3262
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 3263
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mPendingFileTransfer size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    .line 3264
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3263
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3267
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3268
    const-string v1, "onFileComplete next send file"

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3269
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->removeNextFtMessage()Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v1

    .line 3271
    .local v1, "nextFtMsg":Lcom/sec/internal/ims/im/FtMessage;
    if-eqz v1, :cond_4

    .line 3272
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtMessage;->getFtCallback()Landroid/os/Message;

    move-result-object v2

    if-nez v2, :cond_2

    .line 3273
    const/16 v2, 0x404

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 3279
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 3280
    const/16 v2, 0x3e9

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 3282
    :cond_3
    const/16 v2, 0x40d

    invoke-virtual {p0, v2, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 3283
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->addToProcessingFileTransfer(Lcom/sec/internal/ims/im/FtMessage;)V

    goto :goto_0

    .line 3285
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v2, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V

    .line 3288
    .end local v1    # "nextFtMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_5
    :goto_0
    return-void
.end method

.method private onForceCloseSession()V
    .locals 4

    .line 6005
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 6006
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 6008
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    .line 6009
    .local v0, "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    if-nez v0, :cond_1

    .line 6010
    new-instance v1, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;

    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneId(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    move-object v0, v1

    .line 6012
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getSessionStopReason(Z)Lcom/sec/internal/ims/im/ImSessionStopReason;

    move-result-object v1

    .line 6013
    .local v1, "reason":Lcom/sec/internal/ims/im/ImSessionStopReason;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->handleCloseAllSession(Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 6014
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 6015
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 6016
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 6017
    return-void
.end method

.method private onIncomingSessionProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Z)V
    .locals 1
    .param p1, "msgEvent"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .param p2, "notify"    # Z

    .line 2834
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v0, p1, p0, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onIncomingSessionProcessed(Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Lcom/sec/internal/ims/im/ImSession;Z)V

    .line 2835
    return-void
.end method

.method private onMessageSending(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2161
    const-string v0, "msg cannot be null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2163
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v0, v1, :cond_0

    .line 2164
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 2167
    :cond_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsComposing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2168
    const/16 v0, 0x3f5

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 2170
    :cond_1
    iput-boolean v1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsComposing:Z

    .line 2171
    const/16 v0, 0x405

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    .line 2172
    const/16 v0, 0x406

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    .line 2174
    :goto_0
    return-void
.end method

.method private onReceiveMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 7
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2306
    const-string v0, "msg cannot be null"

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2308
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceiveImMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2309
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 2310
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->updateDeliveredTimestamp(J)V

    .line 2311
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->isDeliveredNotificationRequired()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2312
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->updateDesiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 2313
    const/16 v0, 0x3fd

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 2316
    :cond_0
    instance-of v0, p1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v0, :cond_1

    .line 2317
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage;->onReceived()V

    goto :goto_0

    .line 2318
    :cond_1
    instance-of v0, p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-eqz v0, :cond_2

    .line 2319
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->receiveTransfer()V

    .line 2326
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingActiveUris:Ljava/util/Set;

    iget-object v1, p1, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2327
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v3, p1, Lcom/sec/internal/ims/im/MessageBase;->mRemoteUri:Lcom/sec/ims/util/ImsUri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v6, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingNotificationInterval:I

    move-object v2, p0

    invoke-interface/range {v1 .. v6}, Lcom/sec/internal/ims/im/ImSessionListener;->onComposingReceived(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;ZI)V

    .line 2330
    :cond_3
    return-void
.end method

.method private onRejectSession(Lcom/sec/internal/ims/im/ImSessionRejectReason;)V
    .locals 7
    .param p1, "reason"    # Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 6025
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 6026
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/event/ImSessionInfo;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 6027
    .local v2, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v2, :cond_0

    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v3, v4, :cond_0

    .line 6028
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)Z

    .line 6029
    new-instance v3, Lcom/sec/internal/ims/im/event/RejectImSessionParams;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    iget-object v5, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    const/16 v6, 0x40f

    .line 6030
    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    invoke-direct {v3, v4, v5, p1, v6}, Lcom/sec/internal/ims/im/event/RejectImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionRejectReason;Landroid/os/Message;)V

    .line 6031
    .local v3, "params":Lcom/sec/internal/ims/im/event/RejectImSessionParams;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->rejectImSession(Lcom/sec/internal/ims/im/event/RejectImSessionParams;)V

    .line 6033
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .end local v3    # "params":Lcom/sec/internal/ims/im/event/RejectImSessionParams;
    :cond_0
    goto :goto_0

    .line 6034
    :cond_1
    return-void
.end method

.method private onSendDisplayedNotification(Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;)V"
        }
    .end annotation

    .line 6206
    .local p1, "l":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSendDisplayedNotification : messages = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 6208
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 6209
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfoByMessageId(I)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v9

    .line 6210
    .local v9, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    .line 6211
    .local v2, "rawHandle":Ljava/lang/Object;
    if-eqz v9, :cond_0

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v9, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v3, v4, :cond_0

    .line 6213
    iget-object v2, v9, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    move-object v10, v2

    goto :goto_1

    .line 6215
    :cond_0
    move-object v10, v2

    .end local v2    # "rawHandle":Ljava/lang/Object;
    .local v10, "rawHandle":Ljava/lang/Object;
    :goto_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/MessageBase;->setPreferredLineUri(Lcom/sec/ims/util/ImsUri;)V

    .line 6216
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v5

    const/16 v2, 0x400

    .line 6217
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->toList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 6218
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v8

    .line 6216
    move-object v2, v1

    move-object v3, v10

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/im/MessageBase;->sendDisplayedNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V

    .line 6219
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .end local v9    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .end local v10    # "rawHandle":Ljava/lang/Object;
    goto :goto_0

    .line 6221
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 6222
    const/16 v0, 0x3ff

    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(IJ)V

    .line 6224
    :cond_2
    return-void
.end method

.method private onSendImMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 20
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2182
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "msg cannot be null"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2184
    const-string v2, "onSendImMessage"

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2186
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 2187
    .local v2, "groupCcList":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    instance-of v3, v1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v3, :cond_0

    .line 2188
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v4, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    move-object v5, v1

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage;

    .line 2189
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImMessage;->getGroupCcListUri()Ljava/util/Set;

    move-result-object v5

    .line 2188
    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 2191
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDispositionNotification()Ljava/util/Set;

    move-result-object v15

    .line 2192
    .local v15, "updatedNotification":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isMsgFallbackSupported()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2193
    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_SMS:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v15, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2196
    :cond_1
    new-instance v18, Lcom/sec/internal/ims/im/event/SendMessageParams;

    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    .line 2197
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getUserAlias()Ljava/lang/String;

    move-result-object v6

    .line 2198
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    .line 2199
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDeviceName()Ljava/lang/String;

    move-result-object v11

    .line 2200
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getReliableMessage()Ljava/lang/String;

    move-result-object v12

    iget v3, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    const-string v10, "extra_ft_for_ns"

    invoke-interface {v3, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v13

    .line 2201
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getXmsMessage()Ljava/lang/String;

    move-result-object v14

    const/16 v3, 0x3ec

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v16

    .line 2202
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v3, v18

    move-object v10, v15

    move-object/from16 v19, v15

    .end local v15    # "updatedNotification":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    .local v19, "updatedNotification":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object v15, v2

    invoke-direct/range {v3 .. v17}, Lcom/sec/internal/ims/im/event/SendMessageParams;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/Set;Landroid/os/Message;Ljava/lang/String;)V

    .line 2203
    .local v3, "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendImMessage(Lcom/sec/internal/ims/im/event/SendMessageParams;)V

    .line 2205
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/im/ImSession;->onMessageSending(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2206
    return-void
.end method

.method private onSendImMessageDone(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 19
    .param p1, "ar"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 1992
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_f

    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 1997
    :cond_0
    iget-object v2, v1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    .line 1998
    .local v2, "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v3, v1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Lcom/sec/internal/ims/im/event/SendMessageResult;

    .line 1999
    .local v3, "result":Lcom/sec/internal/ims/im/event/SendMessageResult;
    iget-boolean v4, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mIsProvisional:Z

    if-eqz v4, :cond_1

    iget v4, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 2000
    invoke-direct {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    const-string/jumbo v5, "use_provisional_response_assent"

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 2001
    return-void

    .line 2004
    :cond_1
    iget-object v4, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v4

    .line 2005
    .local v4, "imError":Lcom/sec/internal/ims/im/ImError;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v5

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-nez v5, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v14

    goto :goto_0

    :cond_2
    move v5, v15

    :goto_0
    move v13, v5

    .line 2007
    .local v13, "hasChatbotUri":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onSendImMessageDone : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " retryTimer: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/sec/internal/ims/im/ImSession;->mRetryTimer:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " newContactValue: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " hasChatbotUri: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2011
    iget v5, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    invoke-interface {v5, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isRevocationAvailableMessage(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v5

    if-eqz v5, :cond_5

    if-nez v13, :cond_5

    .line 2012
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isMsgRevocationSupported()Z

    move-result v5

    if-eqz v5, :cond_4

    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v5, :cond_4

    iget-object v5, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    .line 2013
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/Result;->getSipResponse()Lcom/sec/internal/ims/im/SipResponse;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/SipResponse;->SIP_486_BUSY_HERE:Lcom/sec/internal/ims/im/SipResponse;

    if-ne v5, v6, :cond_3

    iget v5, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 2014
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    invoke-interface {v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isSupportRevokeMessageFor486Response()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 2015
    :cond_3
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v5

    .line 2016
    .local v5, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v6, v7, :cond_5

    .line 2017
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->isTemporary()Z

    move-result v6

    if-nez v6, :cond_5

    .line 2018
    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/im/MessageBase;->updateRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 2019
    invoke-direct {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->setRevokeTimer(Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_1

    .line 2021
    .end local v5    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_4
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 2022
    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/im/MessageBase;->updateRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    .line 2023
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->removeMsgFromListForRevoke(Ljava/lang/String;)V

    nop

    .line 2027
    :cond_5
    :goto_1
    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v5, :cond_6

    .line 2028
    iget-object v5, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    new-instance v6, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    invoke-virtual {v2, v5, v6}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 2029
    return-void

    .line 2032
    :cond_6
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v16

    .line 2033
    .local v16, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v16, :cond_8

    .line 2034
    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v5, v6, :cond_7

    .line 2035
    const-string v5, "onSendImMessageDone : msg has already been delivered successfully"

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2036
    sget-object v5, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    iget-object v6, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-static {v5, v6}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v5

    new-instance v6, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    invoke-virtual {v2, v5, v6}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 2038
    return-void

    .line 2039
    :cond_7
    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v5, v6, :cond_8

    .line 2040
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onSendImMessageDone : Message Id "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " had been failed"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    .line 2041
    return-void

    .line 2045
    :cond_8
    iget v5, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    .line 2046
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getCurrentRetryCount()I

    move-result v7

    iget v8, v0, Lcom/sec/internal/ims/im/ImSession;->mRetryTimer:I

    iget-object v9, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2047
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v10

    const/4 v11, 0x0

    instance-of v12, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 2045
    move-object v6, v4

    move/from16 v17, v12

    move v12, v13

    move/from16 v18, v13

    .end local v13    # "hasChatbotUri":Z
    .local v18, "hasChatbotUri":Z
    move/from16 v13, v17

    invoke-interface/range {v5 .. v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v5

    .line 2049
    .local v5, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v6

    .line 2051
    .local v6, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-ne v7, v8, :cond_9

    sget-object v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v6, v7, :cond_9

    .line 2052
    const-string v7, "onSendImMessageDone : GLS fallback to legacy"

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2053
    sget-object v6, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    .line 2055
    :cond_9
    iget v7, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v7, v8, v15, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->forceRefreshCapability(Ljava/util/Set;ZLcom/sec/internal/ims/im/ImError;)V

    .line 2058
    invoke-direct {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->shouldCloseSession(Lcom/sec/internal/ims/im/ImError;)Z

    move-result v7

    if-nez v7, :cond_a

    iget v7, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    invoke-interface {v7, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isCloseSessionNeeded(Lcom/sec/internal/ims/im/ImError;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 2059
    :cond_a
    iget-object v7, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mRawHandle:Ljava/lang/Object;

    sget-object v8, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-direct {v0, v7, v8}, Lcom/sec/internal/ims/im/ImSession;->handleCloseSession(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 2060
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 2063
    :cond_b
    sget-object v7, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v8

    aget v7, v7, v8

    const-wide/16 v8, 0x3e8

    const/16 v10, 0x3eb

    const/4 v11, 0x0

    packed-switch v7, :pswitch_data_0

    .line 2131
    iput-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2132
    iget-object v7, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v2, v7, v5}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto/16 :goto_2

    .line 2125
    :pswitch_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onSendImMessageDone retry_after_regi msgId: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2126
    invoke-virtual {v0, v10, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v0, v7, v8, v9}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 2127
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->incrementRetryCount()V

    .line 2128
    goto/16 :goto_2

    .line 2118
    :pswitch_1
    iget-object v7, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mRawHandle:Ljava/lang/Object;

    sget-object v8, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-direct {v0, v7, v8}, Lcom/sec/internal/ims/im/ImSession;->handleCloseSession(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 2119
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 2120
    iput-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2121
    iget-object v7, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v2, v7, v5}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 2122
    goto/16 :goto_2

    .line 2109
    :pswitch_2
    iput-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2110
    instance-of v7, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v7, :cond_c

    .line 2111
    move-object v7, v2

    check-cast v7, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-direct {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->handleUploadedFileFallback(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;)V

    goto/16 :goto_2

    .line 2113
    :cond_c
    const/16 v7, 0x418

    invoke-virtual {v0, v7, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 2115
    goto/16 :goto_2

    .line 2103
    :pswitch_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "onSendImMessageDone retry_after_session msgId: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2104
    invoke-virtual {v0, v10, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v0, v7, v8, v9}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 2105
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->incrementRetryCount()V

    .line 2106
    goto/16 :goto_2

    .line 2096
    :pswitch_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onSendImMessageDone retry with new contact, msgId: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2097
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2096
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2098
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->incrementRetryCount()V

    .line 2099
    invoke-virtual {v0, v10, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 2100
    goto/16 :goto_2

    .line 2081
    :pswitch_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onSendImMessageDone retry_after msgId: "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2082
    instance-of v7, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v7, :cond_d

    .line 2083
    iget v7, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    .line 2084
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getCurrentRetryCount()I

    move-result v12

    .line 2083
    invoke-interface {v7, v12, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getFtHttpSessionRetryTimer(ILcom/sec/internal/ims/im/ImError;)I

    move-result v7

    .line 2085
    .local v7, "retryTimer":I
    const/4 v12, -0x1

    if-eq v7, v12, :cond_d

    .line 2086
    iput v7, v0, Lcom/sec/internal/ims/im/ImSession;->mRetryTimer:I

    .line 2089
    .end local v7    # "retryTimer":I
    :cond_d
    invoke-virtual {v0, v10, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    iget v10, v0, Lcom/sec/internal/ims/im/ImSession;->mRetryTimer:I

    int-to-long v12, v10

    mul-long/2addr v12, v8

    invoke-virtual {v0, v7, v12, v13}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 2091
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->incrementRetryCount()V

    .line 2092
    iput-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2093
    goto :goto_2

    .line 2070
    :pswitch_6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onSendImMessageDone retry msgId : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2071
    invoke-virtual {v0, v10, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 2072
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase;->incrementRetryCount()V

    .line 2073
    iput-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2074
    sget-object v7, Lcom/sec/internal/ims/im/ImError;->UNSUPPORTED_URI_SCHEME:Lcom/sec/internal/ims/im/ImError;

    if-ne v4, v7, :cond_e

    .line 2075
    const-string v7, "onSendImMessageDone retry with other URI format"

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2076
    iput-boolean v14, v0, Lcom/sec/internal/ims/im/ImSession;->mSwapUriType:Z

    goto :goto_2

    .line 2065
    :pswitch_7
    sget-object v7, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/SendMessageResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v7

    new-instance v8, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v9, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    invoke-virtual {v2, v7, v8}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 2067
    nop

    .line 2135
    :cond_e
    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "onSendImMessageDone - msgId: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, v2, Lcom/sec/internal/ims/im/MessageBase;->mId:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " statusCode: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2136
    return-void

    .line 1993
    .end local v2    # "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    .end local v3    # "result":Lcom/sec/internal/ims/im/event/SendMessageResult;
    .end local v4    # "imError":Lcom/sec/internal/ims/im/ImError;
    .end local v5    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .end local v6    # "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    .end local v16    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local v18    # "hasChatbotUri":Z
    :cond_f
    :goto_3
    const-string/jumbo v2, "result is null"

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    .line 1994
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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

.method private onSendSlmMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 31
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2214
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "msg cannot be null"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2215
    const-string v2, "onSendSlmMessage"

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2217
    iget v2, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 2218
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v4

    .line 2217
    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 2220
    .local v2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-ne v3, v4, :cond_1

    .line 2221
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2222
    .local v3, "participants1":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/util/ImsUri;

    .line 2223
    .local v5, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/util/PublicAccountUri;->convertToPublicAccountUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2224
    .end local v5    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 2225
    :cond_0
    move-object v2, v3

    .line 2228
    .end local v3    # "participants1":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    :cond_1
    const/4 v3, 0x0

    .line 2229
    .local v3, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v15

    .line 2230
    .local v15, "prefUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v15, :cond_2

    sget-object v4, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v15, v4}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 2231
    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 2232
    invoke-virtual {v15}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 2231
    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 2235
    :cond_2
    new-instance v27, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v5

    iget-object v6, v0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    .line 2236
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v7

    .line 2237
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getUserAlias()Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/util/Date;

    invoke-direct {v11}, Ljava/util/Date;-><init>()V

    .line 2238
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDispositionNotification()Ljava/util/Set;

    move-result-object v12

    .line 2239
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v13

    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 2240
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v14

    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    move-object/from16 v16, v4

    const/16 v4, 0x402

    .line 2241
    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v17

    .line 2242
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v4

    move-object/from16 v18, v15

    .end local v15    # "prefUri":Lcom/sec/ims/util/ImsUri;
    .local v18, "prefUri":Lcom/sec/ims/util/ImsUri;
    sget-object v15, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    const/16 v19, 0x1

    const/16 v20, 0x0

    if-ne v4, v15, :cond_3

    move/from16 v21, v19

    goto :goto_1

    :cond_3
    move/from16 v21, v20

    .line 2243
    :goto_1
    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v22

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDeviceName()Ljava/lang/String;

    move-result-object v23

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getReliableMessage()Ljava/lang/String;

    move-result-object v24

    iget v4, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 2244
    invoke-direct {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    const-string v15, "extra_ft_for_ns"

    invoke-interface {v4, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v25

    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v28

    .line 2245
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_4

    move/from16 v29, v19

    goto :goto_2

    :cond_4
    move/from16 v29, v20

    .line 2246
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v26

    move-object/from16 v15, v16

    move-object/from16 v4, v27

    move-object/from16 v30, v18

    .end local v18    # "prefUri":Lcom/sec/ims/util/ImsUri;
    .local v30, "prefUri":Lcom/sec/ims/util/ImsUri;
    move-object/from16 v16, v2

    move/from16 v18, v21

    move-object/from16 v19, v3

    move/from16 v20, v22

    move-object/from16 v21, v23

    move-object/from16 v22, v24

    move/from16 v23, v25

    move-object/from16 v24, v28

    move/from16 v25, v29

    invoke-direct/range {v4 .. v26}, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Landroid/os/Message;ZLcom/sec/ims/util/ImsUri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;)V

    .line 2247
    .local v4, "slmMessageParams":Lcom/sec/internal/ims/im/event/SendSlmMessageParams;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getReportMsgParams()Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 2248
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getReportMsgParams()Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    move-result-object v5

    iput-object v5, v4, Lcom/sec/internal/ims/im/event/SendSlmMessageParams;->mReportMsgParams:Lcom/sec/internal/ims/im/event/SendReportMsgParams;

    .line 2251
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    iget-object v6, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImConfig;->getPagerModeLimit()I

    move-result v6

    if-le v5, v6, :cond_6

    .line 2252
    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_LARGE_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    goto :goto_3

    :cond_6
    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_PAGER_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 2251
    :goto_3
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/im/MessageBase;->setMessagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)V

    .line 2254
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mSlmService:Lcom/sec/internal/ims/im/ISlmServiceInterface;

    invoke-interface {v5, v4}, Lcom/sec/internal/ims/im/ISlmServiceInterface;->sendSlmMessage(Lcom/sec/internal/ims/im/event/SendSlmMessageParams;)V

    .line 2255
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/im/ImSession;->onMessageSending(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2256
    return-void
.end method

.method private onSendSlmMessageDone(Lcom/sec/internal/ims/util/AsyncResult;)V
    .locals 11
    .param p1, "ar"    # Lcom/sec/internal/ims/util/AsyncResult;

    .line 2264
    iget-object v0, p1, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/im/event/Result;

    .line 2265
    .local v0, "r":Lcom/sec/internal/ims/im/event/Result;
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v9

    .line 2266
    .local v9, "result":Lcom/sec/internal/ims/im/ImError;
    iget-object v1, p1, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 2268
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v9, v2, :cond_0

    .line 2269
    new-instance v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 2270
    return-void

    .line 2273
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/IGetter;->getPendingMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v10

    .line 2274
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    .local v10, "message":Lcom/sec/internal/ims/im/MessageBase;
    if-nez v10, :cond_1

    .line 2275
    const-string v1, "onSendSlmMessageDone: No message in pending message list. Ignore."

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2276
    return-void

    .line 2279
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getPreferredUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-nez v1, :cond_3

    .line 2280
    iget v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    .line 2281
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase;->getCurrentRetryCount()I

    move-result v3

    iget v4, p0, Lcom/sec/internal/ims/im/ImSession;->mRetryTimer:I

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2282
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v6

    const/4 v7, 0x1

    instance-of v8, v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    .line 2280
    move-object v2, v9

    invoke-interface/range {v1 .. v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleSendingMessageFailure(Lcom/sec/internal/ims/im/ImError;IILcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ChatData$ChatType;ZZ)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v1

    .line 2283
    .local v1, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v2

    .line 2284
    .local v2, "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 2285
    sget-object v3, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    .line 2292
    invoke-virtual {v10, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto :goto_0

    .line 2287
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onSendSlmMessageDone retry msgId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2288
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase;->incrementRetryCount()V

    .line 2289
    const/16 v3, 0x418

    invoke-virtual {p0, v3, v10}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 2290
    nop

    .line 2295
    .end local v1    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .end local v2    # "statusCode":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;
    :goto_0
    goto :goto_1

    .line 2296
    :cond_3
    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    invoke-virtual {v10, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 2298
    :goto_1
    return-void
.end method

.method private onSessionClosed(Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 4420
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedEvent:Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 4421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSessionClosed : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4422
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    if-eqz v0, :cond_10

    .line 4423
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    .line 4424
    .local v0, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v0, :cond_f

    .line 4425
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v1

    if-nez v1, :cond_e

    .line 4426
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 4427
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v1

    .line 4428
    .local v1, "err":Lcom/sec/internal/ims/im/ImError;
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_REMOTE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 4429
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->CONFERENCE_PARTY_BOOTED:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4430
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->KICKED_OUT_BY_LEADER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto/16 :goto_1

    .line 4431
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->CONFERENCE_CALL_COMPLETED:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4432
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->GROUP_CHAT_DISMISSED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto/16 :goto_1

    .line 4433
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE_BEARER_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_2

    .line 4434
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_WITH_480_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto/16 :goto_1

    .line 4435
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->SESSION_TIMED_OUT:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_3

    .line 4436
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_WITH_408_REASON_CODE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto/16 :goto_1

    .line 4437
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/ImError;

    if-eq v1, v2, :cond_4

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/ImError;

    if-eq v1, v2, :cond_4

    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NETWORK_ERROR:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_5

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 4440
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v2

    if-nez v2, :cond_4

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    .line 4441
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 4442
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 4443
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto :goto_1

    .line 4444
    :cond_5
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE_GONE:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_8

    .line 4445
    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mReferredBy:Lcom/sec/ims/util/ImsUri;

    if-eqz v2, :cond_6

    .line 4446
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "receive BYE with 410 reason. referred by = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mReferredBy:Lcom/sec/ims/util/ImsUri;

    .line 4447
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4446
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4448
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->KICKED_OUT_BY_LEADER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 4449
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->setSessionUri(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_0

    .line 4450
    :cond_6
    iget v2, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    const-string/jumbo v3, "support_chat_close_by_server"

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 4451
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->LEFT_BY_SERVER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 4453
    :cond_7
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_9

    .line 4454
    sget-object v2, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {p0, v3, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->forceCancelFt(ZLcom/sec/internal/ims/im/CancelReason;Z)V

    goto :goto_1

    .line 4456
    :cond_8
    sget-object v2, Lcom/sec/internal/ims/im/ImError;->NORMAL_RELEASE:Lcom/sec/internal/ims/im/ImError;

    if-ne v1, v2, :cond_9

    iget-boolean v2, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mIsInviteForBye:Z

    if-eqz v2, :cond_9

    .line 4457
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->CLOSED_BY_LOCAL:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 4459
    .end local v1    # "err":Lcom/sec/internal/ims/im/ImError;
    :cond_9
    :goto_1
    goto :goto_2

    .line 4460
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "session closed event for invalid handle current : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " event.mRawHandle : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4463
    :goto_2
    iget-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    if-ne v1, v2, :cond_b

    .line 4464
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 4465
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c

    .line 4466
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->updateSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    goto :goto_3

    .line 4469
    :cond_b
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0x40b

    iget-object v3, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 4473
    :cond_c
    :goto_3
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->hasActiveImSessionInfo()Z

    move-result v1

    if-nez v1, :cond_d

    .line 4474
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->FailCurrentMessages(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 4477
    :cond_d
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isVoluntaryDeparture()Z

    move-result v1

    if-eqz v1, :cond_e

    iget-boolean v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mIsInviteForBye:Z

    if-eqz v1, :cond_e

    .line 4478
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 4479
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v1, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onChatDeparted(Lcom/sec/internal/ims/im/ImSession;)V

    .line 4483
    :cond_e
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    goto :goto_4

    .line 4485
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSessionClosed : unknown rawHandle = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4488
    .end local v0    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_10
    :goto_4
    return-void
.end method

.method private onSessionEstablished(Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V
    .locals 6
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;

    .line 4320
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSessionEstablished : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4322
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    .line 4323
    .local v0, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v0, :cond_1

    .line 4324
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    iput-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 4325
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v1

    if-nez v1, :cond_0

    .line 4326
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->updateSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 4327
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 4328
    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mFeatures:Ljava/util/EnumSet;

    invoke-static {v1}, Ljava/util/EnumSet;->copyOf(Ljava/util/EnumSet;)Ljava/util/EnumSet;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mSupportedFeatures:Ljava/util/EnumSet;

    .line 4329
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    .line 4330
    .local v2, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->conferenceUriChanged()V

    .line 4331
    .end local v2    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    goto :goto_0

    .line 4333
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getHandler()Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0x40b

    iget-object v3, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 4334
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 4336
    iget-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mStartingReason:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->EXTENDING_1_1_TO_GROUP:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    if-ne v1, v2, :cond_2

    iget-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mPrevExtendRawHandle:Ljava/lang/Object;

    if-eqz v1, :cond_2

    .line 4338
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    new-instance v2, Lcom/sec/internal/ims/im/event/StopImSessionParams;

    iget-object v3, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mPrevExtendRawHandle:Ljava/lang/Object;

    sget-object v4, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/sec/internal/ims/im/event/StopImSessionParams;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;Landroid/os/Message;)V

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/IImServiceInterface;->stopImSession(Lcom/sec/internal/ims/im/event/StopImSessionParams;)V

    .line 4340
    iput-object v5, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mPrevExtendRawHandle:Ljava/lang/Object;

    goto :goto_1

    .line 4343
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EVENT_SESSION_ESTABLISHED unknown rawHandle : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4346
    :cond_2
    :goto_1
    return-void
.end method

.method private onStartSession(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V
    .locals 44
    .param p1, "imMsg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "startingReason"    # Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;
    .param p3, "isInviteForBye"    # Z

    .line 3836
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v15, p3

    const-string/jumbo v3, "onStartSession"

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3840
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v14

    .line 3842
    .local v14, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    const/4 v13, 0x1

    if-nez v3, :cond_0

    invoke-interface {v14}, Ljava/util/Set;->size()I

    move-result v3

    if-le v3, v13, :cond_0

    .line 3843
    sget-object v3, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->updateChatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)V

    .line 3846
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v12, v3

    .line 3847
    .local v12, "dumps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v14}, Ljava/util/Set;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3848
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    const-string v4, "1"

    const-string v5, "0"

    if-eqz v3, :cond_1

    move-object v3, v4

    goto :goto_0

    :cond_1
    move-object v3, v5

    :goto_0
    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3849
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->ordinal()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v12, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3850
    if-eqz v15, :cond_2

    goto :goto_1

    :cond_2
    move-object v4, v5

    :goto_1
    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3851
    const v3, 0x40000018    # 2.0000057f

    const/4 v10, 0x0

    const-string v4, ""

    invoke-static {v3, v10, v4, v12}, Lcom/sec/internal/ims/config/ImsUtil;->listToDumpFormat(IILjava/lang/String;Ljava/util/List;)V

    .line 3854
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getGroupChatEnabled()Z

    move-result v3

    if-nez v3, :cond_3

    .line 3855
    iget v3, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->GROUPCHAT_DISABLED:Lcom/sec/internal/ims/im/ImError;

    .line 3856
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v5

    .line 3855
    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleImFailure(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v3

    .local v3, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    goto :goto_2

    .line 3857
    .end local v3    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne v3, v4, :cond_5

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 3858
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->isParticipantBasedClosedGroupChat()Z

    move-result v3

    if-nez v3, :cond_5

    iget v3, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 3859
    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v3

    const-string v4, "allow_only_opengroupchat"

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 3860
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getSlmAuth()Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImConfig$SlmAuth;->ENABLED:Lcom/sec/internal/ims/im/ImConfig$SlmAuth;

    if-ne v3, v4, :cond_4

    .line 3861
    new-instance v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .restart local v3    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    goto :goto_2

    .line 3863
    .end local v3    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    :cond_4
    new-instance v3, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .restart local v3    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    goto :goto_2

    .line 3866
    .end local v3    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    :cond_5
    iget v3, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    sget-wide v6, Lcom/sec/ims/options/Capabilities;->FEATURE_IM_SERVICE:J

    .line 3867
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v8

    invoke-virtual/range {p0 .. p1}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v9

    .line 3866
    move-object v5, v14

    invoke-interface/range {v4 .. v9}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkCapability(Ljava/util/Set;JLcom/sec/internal/ims/im/ChatData$ChatType;Z)Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    move-result-object v3

    .line 3870
    .restart local v3    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    :goto_2
    if-eqz v1, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    if-ne v4, v5, :cond_6

    .line 3871
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v4, v5, :cond_6

    .line 3872
    const-string/jumbo v4, "onStartSession : GLS fallback to legacy"

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3873
    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    move-object v3, v4

    .line 3876
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onStartSession: statusCode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3878
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 3879
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v4, v5, :cond_7

    .line 3880
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v4, v5, :cond_8

    .line 3881
    :cond_7
    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NO_RETRY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    move-object v3, v4

    move-object v11, v3

    goto :goto_3

    .line 3884
    :cond_8
    move-object v11, v3

    .end local v3    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .local v11, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    :goto_3
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-ne v3, v4, :cond_b

    .line 3885
    if-eqz v1, :cond_a

    .line 3886
    instance-of v3, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v3, :cond_9

    .line 3887
    move-object v3, v1

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->handleUploadedFileFallback(Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;)V

    move-object v4, v2

    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v43, v14

    move-object v2, v1

    goto/16 :goto_e

    .line 3889
    :cond_9
    const-string/jumbo v3, "onStartSession, sendMessage SLM"

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3890
    const/16 v3, 0x418

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    move-object v4, v2

    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v43, v14

    move-object v2, v1

    goto/16 :goto_e

    .line 3893
    :cond_a
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    move-object v4, v2

    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v43, v14

    move-object v2, v1

    goto/16 :goto_e

    .line 3895
    :cond_b
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;->getStatusCode()Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->NONE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    if-eq v3, v4, :cond_d

    .line 3896
    if-eqz v1, :cond_c

    .line 3897
    const-string/jumbo v3, "onStartSession, display error or sendMessage error"

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3898
    sget-object v3, Lcom/sec/internal/ims/im/ImError;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->NONE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 3899
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    .line 3898
    invoke-virtual {v1, v3, v11}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    move-object v4, v2

    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v43, v14

    move-object v2, v1

    goto/16 :goto_e

    .line 3902
    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    move-object v4, v2

    move-object/from16 v41, v11

    move-object/from16 v42, v12

    move-object/from16 v43, v14

    move-object v2, v1

    goto/16 :goto_e

    .line 3905
    :cond_d
    const-string/jumbo v3, "onStartSession, sendMessage IM"

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3907
    const/4 v3, 0x0

    .line 3908
    .local v3, "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    if-eqz v1, :cond_12

    .line 3909
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->isFirstMessageInStart(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 3910
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initializing SendMessageParams: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->isFirstMsgInvite()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3911
    nop

    .line 3912
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDispositionNotification()Ljava/util/Set;

    move-result-object v4

    .line 3915
    .local v4, "updatedNotification":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->getRcsProfile()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 3916
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->SIMPLE_IM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-eq v5, v6, :cond_f

    .line 3917
    :cond_e
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isMsgFallbackSupported()Z

    move-result v5

    if-eqz v5, :cond_10

    .line 3918
    :cond_f
    sget-object v5, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_SMS:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3920
    :cond_10
    new-instance v5, Lcom/sec/internal/ims/im/event/SendMessageParams;

    const/16 v17, 0x0

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getUserAlias()Ljava/lang/String;

    move-result-object v19

    .line 3921
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v21

    new-instance v22, Ljava/util/Date;

    invoke-direct/range {v22 .. v22}, Ljava/util/Date;-><init>()V

    .line 3922
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getDeviceName()Ljava/lang/String;

    move-result-object v24

    .line 3923
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getReliableMessage()Ljava/lang/String;

    move-result-object v25

    iget v6, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 3924
    invoke-direct {v0, v6}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    const-string v7, "extra_ft_for_ns"

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v26

    .line 3925
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getXmsMessage()Ljava/lang/String;

    move-result-object v27

    const/16 v28, 0x0

    const/16 v6, 0x3ec

    .line 3926
    invoke-virtual {v0, v6, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v29

    .line 3927
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v30

    move-object/from16 v16, v5

    move-object/from16 v23, v4

    invoke-direct/range {v16 .. v30}, Lcom/sec/internal/ims/im/event/SendMessageParams;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Date;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/Set;Landroid/os/Message;Ljava/lang/String;)V

    move-object v3, v5

    .line 3928
    .end local v4    # "updatedNotification":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object v9, v3

    goto :goto_4

    .line 3932
    :cond_11
    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3940
    :cond_12
    move-object v9, v3

    .end local v3    # "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    .local v9, "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "msgParams being passed : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 3942
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->CPM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-ne v3, v4, :cond_17

    .line 3947
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v3, v4, :cond_13

    .line 3948
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->setInReplyToContributionId(Ljava/lang/String;)V

    .line 3951
    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->setDirection(Lcom/sec/internal/ims/im/ImDirection;)V

    .line 3953
    :cond_13
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-nez v3, :cond_14

    .line 3954
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->setContributionId(Ljava/lang/String;)V

    .line 3957
    :cond_14
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_15

    .line 3958
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateConversationId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->setConversationId(Ljava/lang/String;)V

    .line 3960
    :cond_15
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 3961
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-eqz v3, :cond_16

    .line 3962
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_16
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v3

    .line 3961
    :goto_5
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->setContributionId(Ljava/lang/String;)V

    goto :goto_6

    .line 3964
    :cond_17
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 3966
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->setContributionId(Ljava/lang/String;)V

    .line 3974
    :cond_18
    :goto_6
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v3

    .line 3975
    .local v8, "receivers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 3976
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 3978
    :cond_19
    invoke-direct {v0, v14}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsNetworkPreferredUri(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 3979
    .local v3, "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v8, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 3986
    .end local v3    # "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    :goto_7
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    const/4 v7, 0x0

    if-eqz v3, :cond_1a

    .line 3987
    invoke-interface {v8}, Ljava/util/List;->clear()V

    .line 3988
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v4, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 3989
    invoke-virtual {v5}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v5

    .line 3988
    invoke-virtual {v3, v4, v5, v7}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3990
    iput-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mNewContactValueUri:Lcom/sec/ims/util/ImsUri;

    .line 3996
    :cond_1a
    iget-boolean v3, v0, Lcom/sec/internal/ims/im/ImSession;->mSwapUriType:Z

    if-eqz v3, :cond_1b

    .line 3997
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/util/UriGenerator;->swapUriType(Ljava/util/List;)Ljava/util/Set;

    move-result-object v3

    .line 3998
    .restart local v3    # "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v8}, Ljava/util/List;->clear()V

    .line 3999
    invoke-interface {v8, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 4000
    iput-boolean v10, v0, Lcom/sec/internal/ims/im/ImSession;->mSwapUriType:Z

    .line 4003
    .end local v3    # "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    :cond_1b
    const/4 v3, 0x0

    .line 4004
    .local v3, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 4005
    .local v6, "prefUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v6, :cond_1c

    sget-object v4, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v6, v4}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1c

    .line 4006
    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 4007
    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v10

    .line 4006
    invoke-virtual {v4, v5, v10, v7}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    move-object/from16 v28, v3

    goto :goto_8

    .line 4012
    :cond_1c
    move-object/from16 v28, v3

    .end local v3    # "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    .local v28, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    :goto_8
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateUuid()Ljava/lang/String;

    move-result-object v10

    .line 4013
    .local v10, "sessionKey":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onStartSession : temporary sessionKey"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4015
    const/16 v3, 0x3ea

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v29

    .line 4016
    .local v29, "cb":Landroid/os/Message;
    const/16 v3, 0x414

    invoke-virtual {v0, v3, v10}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v30

    .line 4017
    .local v30, "synchronousCb":Landroid/os/Message;
    const/16 v3, 0x40c

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v31

    .line 4019
    .local v31, "provisionalCb":Landroid/os/Message;
    new-instance v3, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    sget-object v19, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    sget-object v20, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 4021
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v4

    if-eqz v4, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    move-object/from16 v21, v4

    goto :goto_9

    :cond_1d
    move-object/from16 v21, v7

    :goto_9
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v22

    .line 4022
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v23

    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mSdpContentType:Ljava/lang/String;

    move-object/from16 v17, v3

    move-object/from16 v18, v10

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    invoke-direct/range {v17 .. v25}, Lcom/sec/internal/ims/im/event/ImSessionInfo;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v5, v3

    .line 4023
    .local v5, "sessionInfo":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    iput-boolean v15, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mIsInviteForBye:Z

    .line 4024
    iput-object v2, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mStartingReason:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 4026
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->addImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 4027
    invoke-direct {v0, v5}, Lcom/sec/internal/ims/im/ImSession;->updateSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 4036
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getImIncludeSubjectHeader()Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-nez v3, :cond_1e

    instance-of v3, v1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v3, :cond_1e

    .line 4038
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v3

    const-string v4, "line.separator"

    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, " "

    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->setSubject(Ljava/lang/String;)V

    .line 4043
    :cond_1e
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v3, v4, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v3

    if-nez v3, :cond_1f

    .line 4044
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v3, v13}, Lcom/sec/internal/ims/im/ChatData;->setIconUpdatedRequiredOnSessionEstablished(Z)V

    const/4 v4, 0x0

    goto :goto_a

    .line 4046
    :cond_1f
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/ChatData;->setIconUpdatedRequiredOnSessionEstablished(Z)V

    .line 4049
    :goto_a
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mSdpContentType:Ljava/lang/String;

    .line 4050
    .local v3, "contentTypeStack":Ljava/lang/String;
    if-nez v3, :cond_20

    if-eqz v1, :cond_20

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_20

    .line 4051
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v32, v3

    goto :goto_b

    .line 4054
    :cond_20
    move-object/from16 v32, v3

    .end local v3    # "contentTypeStack":Ljava/lang/String;
    .local v32, "contentTypeStack":Ljava/lang/String;
    :goto_b
    new-instance v33, Lcom/sec/internal/ims/im/event/StartImSessionParams;

    iget-object v7, v0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v16

    .line 4055
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getUserAlias()Ljava/lang/String;

    move-result-object v20

    sget-object v21, Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;->NORMAL:Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;

    .line 4056
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v22

    .line 4057
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v23

    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    .line 4058
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v24

    .line 4059
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v25

    invoke-static/range {v25 .. v25}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isClosedGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v25

    iget-object v2, v0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    iget-object v1, v0, Lcom/sec/internal/ims/im/ImSession;->mAcceptTypes:Ljava/util/List;

    move-object/from16 v26, v1

    iget-object v1, v0, Lcom/sec/internal/ims/im/ImSession;->mAcceptWrappedTypes:Ljava/util/List;

    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 4061
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v34

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-nez v4, :cond_21

    .line 4062
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_21

    move/from16 v27, v13

    goto :goto_c

    :cond_21
    const/16 v27, 0x0

    :goto_c
    move-object/from16 v35, v3

    move-object/from16 v3, v33

    move-object v4, v7

    move-object/from16 v36, v5

    .end local v5    # "sessionInfo":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .local v36, "sessionInfo":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    move-object/from16 v5, v16

    move-object/from16 v37, v6

    .end local v6    # "prefUri":Lcom/sec/ims/util/ImsUri;
    .local v37, "prefUri":Lcom/sec/ims/util/ImsUri;
    move-object v6, v8

    move-object/from16 v7, v18

    move-object/from16 v38, v8

    .end local v8    # "receivers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v38, "receivers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v8, v19

    move-object/from16 v39, v9

    .end local v9    # "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    .local v39, "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    move-object/from16 v9, v20

    move-object/from16 v40, v10

    .end local v10    # "sessionKey":Ljava/lang/String;
    .local v40, "sessionKey":Ljava/lang/String;
    move-object/from16 v10, v21

    move-object/from16 v41, v11

    .end local v11    # "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .local v41, "strategyResponse":Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    move/from16 v11, v22

    move-object/from16 v42, v12

    .end local v12    # "dumps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v42, "dumps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v12, v32

    move-object/from16 v13, v29

    move-object/from16 v43, v14

    .end local v14    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .local v43, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v14, v31

    move-object/from16 v15, v30

    move-object/from16 v16, v39

    move-object/from16 v17, v23

    move-object/from16 v18, v35

    move/from16 v19, v24

    move/from16 v20, v25

    move-object/from16 v21, v28

    move/from16 v22, p3

    move-object/from16 v23, v2

    move-object/from16 v24, v26

    move-object/from16 v25, v1

    move-object/from16 v26, v34

    invoke-direct/range {v3 .. v27}, Lcom/sec/internal/ims/im/event/StartImSessionParams;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/event/StartImSessionParams$ServiceType;ZLjava/lang/String;Landroid/os/Message;Landroid/os/Message;Landroid/os/Message;Lcom/sec/internal/ims/im/event/SendMessageParams;Ljava/lang/String;Ljava/lang/String;ZZLcom/sec/ims/util/ImsUri;ZLjava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Z)V

    move-object/from16 v1, v33

    .line 4065
    .local v1, "params":Lcom/sec/internal/ims/im/event/StartImSessionParams;
    move-object/from16 v2, p1

    if-eqz v2, :cond_22

    iget-object v3, v2, Lcom/sec/internal/ims/im/MessageBase;->mContentType:Ljava/lang/String;

    if-eqz v3, :cond_22

    iget-object v3, v2, Lcom/sec/internal/ims/im/MessageBase;->mContentType:Ljava/lang/String;

    .line 4066
    const-string v4, "application/vnd.gsma.rcspushlocation+xml"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 4067
    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/sec/internal/ims/im/event/StartImSessionParams;->mIsGeolocationPush:Z

    .line 4070
    :cond_22
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v3, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->startImSession(Lcom/sec/internal/ims/im/event/StartImSessionParams;)V

    .line 4072
    if-eqz v2, :cond_23

    if-eqz v39, :cond_23

    .line 4073
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/im/ImSession;->onMessageSending(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 4076
    :cond_23
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v3

    if-nez v3, :cond_24

    if-nez p3, :cond_24

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->RESTARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    move-object/from16 v4, p2

    if-eq v4, v3, :cond_25

    .line 4078
    sget-object v3, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession;->updateParticipantsStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    goto :goto_d

    .line 4076
    :cond_24
    move-object/from16 v4, p2

    .line 4080
    :cond_25
    :goto_d
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mClosedEvent:Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 4081
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 4083
    .end local v1    # "params":Lcom/sec/internal/ims/im/event/StartImSessionParams;
    .end local v28    # "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    .end local v29    # "cb":Landroid/os/Message;
    .end local v30    # "synchronousCb":Landroid/os/Message;
    .end local v31    # "provisionalCb":Landroid/os/Message;
    .end local v32    # "contentTypeStack":Ljava/lang/String;
    .end local v36    # "sessionInfo":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .end local v37    # "prefUri":Lcom/sec/ims/util/ImsUri;
    .end local v38    # "receivers":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v39    # "msgParams":Lcom/sec/internal/ims/im/event/SendMessageParams;
    .end local v40    # "sessionKey":Ljava/lang/String;
    :goto_e
    return-void
.end method

.method private onStartSessionDone(Landroid/os/Message;)V
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 4128
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 4129
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;

    .line 4130
    .local v1, "startResult":Lcom/sec/internal/ims/im/event/StartImSessionResult;
    iget-object v2, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/Result;->getImError()Lcom/sec/internal/ims/im/ImError;

    move-result-object v2

    .line 4131
    .local v2, "error":Lcom/sec/internal/ims/im/ImError;
    iget v3, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRetryTimer:I

    iput v3, p0, Lcom/sec/internal/ims/im/ImSession;->mRetryTimer:I

    .line 4133
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 4134
    .local v3, "dumps":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4135
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/StartImSessionResult;->toCriticalLog()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4136
    const/4 v4, 0x0

    const v5, 0x40000019    # 2.000006f

    const-string v6, ""

    invoke-static {v5, v4, v6, v3}, Lcom/sec/internal/ims/config/ImsUtil;->listToDumpFormat(IILjava/lang/String;Ljava/util/List;)V

    .line 4138
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onStartSessionDone : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4139
    iget-object v5, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v5

    .line 4140
    .local v5, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v5, :cond_13

    .line 4141
    sget-object v6, Lcom/sec/internal/ims/im/ImError;->SUCCESS:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v6, :cond_4

    .line 4142
    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    iput-object v4, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 4143
    iget-object v4, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    iput-object v4, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    .line 4144
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedImSessionInfo:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 4145
    invoke-direct {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->updateSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V

    .line 4147
    :cond_0
    iget-boolean v4, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mIsMsgFallbackSupported:Z

    iget-boolean v6, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mIsMsgRevokeSupported:Z

    invoke-virtual {p0, v4, v6}, Lcom/sec/internal/ims/im/ImSession;->setNetworkFallbackMech(ZZ)V

    .line 4150
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isMsgRevocationSupported()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 4151
    const/4 v4, 0x0

    .line 4152
    .local v4, "message":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 4153
    .local v7, "id":I
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v8, v7}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v4

    .line 4154
    if-eqz v4, :cond_1

    .line 4155
    sget-object v8, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/im/MessageBase;->updateRevocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)V

    goto :goto_1

    .line 4157
    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "message from mGetter is null. id : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    .line 4159
    .end local v7    # "id":I
    :goto_1
    goto :goto_0

    .line 4160
    :cond_2
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->removeMsgFromListForRevoke(Ljava/util/Collection;)V

    .line 4163
    .end local v4    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :cond_3
    iget-boolean v4, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mIsChatbotRole:Z

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->updateIsChatbotRole(Z)V

    .line 4164
    iget-object v4, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->startSessionEstablishmentTimer(Ljava/lang/Object;)V

    .line 4170
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImConfig;->getUserAliasEnabled()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-nez v4, :cond_14

    .line 4171
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/ImParticipant;

    .line 4173
    .local v4, "participant":Lcom/sec/internal/ims/im/ImParticipant;
    iget-object v6, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRemoteUserDisplayName:Ljava/lang/String;

    invoke-virtual {p0, v6, v4}, Lcom/sec/internal/ims/im/ImSession;->updateParticipantAlias(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 4174
    .end local v4    # "participant":Lcom/sec/internal/ims/im/ImParticipant;
    goto/16 :goto_5

    .line 4176
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getHandler()Landroid/os/Handler;

    move-result-object v6

    const/16 v7, 0x40b

    iget-object v8, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v6, v7, v8}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 4178
    invoke-direct {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->removeImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)Z

    .line 4179
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->hasActiveImSessionInfo()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 4180
    const-string/jumbo v4, "onStartSessionDone : race condition, waiting events of another session"

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 4181
    :cond_5
    iget-object v6, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mStartingReason:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    sget-object v7, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->AUTOMATIC_REJOINING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    if-ne v6, v7, :cond_8

    .line 4182
    const-string/jumbo v4, "onStartSessionDone : automatic rejoining was unsuccessful. Ignore the startResult"

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4184
    iget v4, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needStopAutoRejoin(Lcom/sec/internal/ims/im/ImError;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 4185
    iget-boolean v4, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mIsInviteForBye:Z

    if-eqz v4, :cond_6

    .line 4186
    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->setSessionUri(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_2

    .line 4188
    :cond_6
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    sget-object v6, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_BY_USER:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 4191
    :cond_7
    :goto_2
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    goto/16 :goto_5

    .line 4192
    :cond_8
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v6

    if-eqz v6, :cond_9

    iget v6, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    invoke-interface {v6, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->shouldRestartSession(Lcom/sec/internal/ims/im/ImError;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 4193
    const-string/jumbo v6, "onStartSessionDone : Rejoining groupchat was unsuccessful. Restart groupchat"

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4195
    iget-boolean v6, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mIsInviteForBye:Z

    invoke-direct {p0, v6, v4}, Lcom/sec/internal/ims/im/ImSession;->restartSession(ZZ)V

    goto/16 :goto_5

    .line 4196
    :cond_9
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->shouldRestartSessionWithNewID(Lcom/sec/internal/ims/im/ImError;)Z

    move-result v6

    if-eqz v6, :cond_a

    iget-boolean v6, v5, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mIsInviteForBye:Z

    if-nez v6, :cond_a

    .line 4197
    const-string/jumbo v6, "onStartSessionDone : User is not authorized to rejoin the group. start new chat"

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4199
    const/4 v6, 0x1

    invoke-direct {p0, v4, v6}, Lcom/sec/internal/ims/im/ImSession;->restartSession(ZZ)V

    goto/16 :goto_5

    .line 4201
    :cond_a
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_d

    .line 4202
    iget-object v6, v0, Lcom/sec/internal/ims/util/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v6, Lcom/sec/internal/ims/im/MessageBase;

    .line 4203
    .local v6, "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v6, :cond_c

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/sec/internal/ims/im/ImSession;->isFirstMessageInStart(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    sget-object v7, Lcom/sec/internal/ims/im/ImError;->BUSY_HERE:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v7, :cond_c

    .line 4205
    const-string/jumbo v7, "onStartSessionDone : handle 486 response as SUCCESS for the message in INVITE."

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4207
    const/4 v7, 0x0

    .line 4208
    .local v7, "nextMsg":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/im/MessageBase;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/sec/internal/ims/im/ImSession;->isFirstMessageInStart(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 4209
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v8

    move-object v7, v8

    check-cast v7, Lcom/sec/internal/ims/im/MessageBase;

    .line 4211
    :cond_b
    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->NORMAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    invoke-direct {p0, v7, v8, v4}, Lcom/sec/internal/ims/im/ImSession;->onStartSession(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 4212
    .end local v7    # "nextMsg":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_3

    .line 4213
    :cond_c
    iget-object v4, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    iget-object v7, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-direct {p0, v4, v7}, Lcom/sec/internal/ims/im/ImSession;->FailCurrentMessages(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    .line 4216
    .end local v6    # "imMsg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_d
    :goto_3
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_MAX_GROUP_NUMBER:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_e

    .line 4217
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->MAX_GROUP_NUMBER_REACHED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto :goto_4

    .line 4218
    :cond_e
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->GONE:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_f

    iget v4, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 4219
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    const-string v6, "gone_should_endsession"

    invoke-interface {v4, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 4220
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->GROUP_CHAT_DISMISSED:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto :goto_4

    .line 4221
    :cond_f
    sget-object v4, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_RESTART_GC_CLOSED:Lcom/sec/internal/ims/im/ImError;

    if-ne v2, v4, :cond_10

    iget v4, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 4222
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    const-string/jumbo v6, "support_chat_close_by_server"

    invoke-interface {v4, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 4223
    const-string/jumbo v4, "onStartSessionDone : Chat Close by Server "

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4224
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->LEFT_BY_SERVER:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    iput-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    goto :goto_4

    .line 4226
    :cond_10
    iget v4, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-interface {v4, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->handleSessionFailure(Lcom/sec/internal/ims/im/ImError;)Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    move-result-object v4

    iput-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 4229
    :goto_4
    const/4 v4, -0x1

    .line 4230
    .local v4, "code":I
    iget-object v6, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/event/Result;->getWarningHdr()Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    move-result-object v6

    if-eqz v6, :cond_11

    .line 4231
    iget-object v6, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/event/Result;->getWarningHdr()Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/event/Result$WarningHeader;->getCode()I

    move-result v4

    .line 4233
    :cond_11
    iget v6, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    invoke-interface {v6, v2, v4}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->isNeedToReportToRegiGvn(Lcom/sec/internal/ims/im/ImError;I)Z

    move-result v6

    if-eqz v6, :cond_12

    .line 4234
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v6, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onImErrorReport(Lcom/sec/internal/ims/im/ImError;)V

    .line 4237
    :cond_12
    new-instance v6, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    iget-object v7, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    iget-object v9, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-direct {v6, v7, v8, v9}, Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;-><init>(Ljava/lang/Object;Ljava/lang/String;Lcom/sec/internal/ims/im/event/Result;)V

    iput-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedEvent:Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 4240
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 4241
    .end local v4    # "code":I
    goto :goto_5

    .line 4244
    :cond_13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onStartSessionDone unknown rawHandle : "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/sec/internal/ims/im/event/StartImSessionResult;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 4246
    :cond_14
    :goto_5
    return-void
.end method

.method private processPendingFtMessage(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1864
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isAutoResumable()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1865
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isOutgoing()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 1866
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->resumeTransferFile(Lcom/sec/internal/ims/im/FtMessage;)V

    goto :goto_0

    .line 1867
    :cond_0
    instance-of v0, p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-eqz v0, :cond_1

    .line 1868
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 1869
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->receiveTransfer(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;Z)V

    goto :goto_0

    .line 1870
    :cond_1
    instance-of v0, p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v0, :cond_3

    .line 1871
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 1872
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v0

    .line 1873
    .local v0, "status":Lcom/sec/internal/ims/im/MessageBase$Status;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isOutgoing()Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v0, v1, :cond_4

    .line 1874
    :cond_2
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->sendImMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_0

    .line 1876
    .end local v0    # "status":Lcom/sec/internal/ims/im/MessageBase$Status;
    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isPctMode()Z

    move-result v0

    if-nez v0, :cond_4

    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "auto_resend_failed_ft"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isOutgoing()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getCancelReason()Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    if-eq v0, v1, :cond_4

    .line 1877
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->resumeTransferFile(Lcom/sec/internal/ims/im/FtMessage;)V

    nop

    .line 1880
    :cond_4
    :goto_0
    return-void
.end method

.method private processPendingImMessage(Lcom/sec/internal/ims/im/ImMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/ImMessage;

    .line 1852
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v0

    .line 1853
    .local v0, "status":Lcom/sec/internal/ims/im/MessageBase$Status;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->isOutgoing()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v0, v1, :cond_1

    .line 1854
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->sendImMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1856
    :cond_1
    return-void
.end method

.method private releaseWakeLock(Ljava/lang/Object;)V
    .locals 2
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 583
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseWakeLock: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 585
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 587
    :cond_0
    return-void
.end method

.method private removeImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;
    .locals 2
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 5724
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    .line 5725
    .local v0, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v0, :cond_0

    .line 5726
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 5727
    return-object v0

    .line 5729
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method private removeImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)Z
    .locals 1
    .param p1, "info"    # Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5739
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private removeInProgressRequestCallback(Landroid/os/Message;)V
    .locals 2
    .param p1, "cb"    # Landroid/os/Message;

    .line 6327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeInProgressRequestCallback: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6328
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 6330
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInProgressRequestCallbacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6331
    const/16 v0, 0x429

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    .line 6333
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->handlePendingEvents()V

    .line 6335
    :cond_0
    return-void
.end method

.method private removeNextFtMessage()Lcom/sec/internal/ims/im/FtMessage;
    .locals 2

    .line 5410
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getNextFtMessage, current queue size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5411
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5412
    const/4 v0, 0x0

    return-object v0

    .line 5415
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtMessage;

    return-object v0
.end method

.method private restartSession(ZZ)V
    .locals 7
    .param p1, "isInviteForBye"    # Z
    .param p2, "withNewID"    # Z

    .line 4381
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->setSessionUri(Lcom/sec/ims/util/ImsUri;)V

    .line 4383
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->RESTARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 4384
    .local v1, "reason":Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;
    if-eqz p2, :cond_2

    .line 4385
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->SIMPLE_IM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-ne v2, v3, :cond_0

    .line 4386
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->setContributionId(Ljava/lang/String;)V

    goto :goto_1

    .line 4388
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateConversationId()Ljava/lang/String;

    move-result-object v2

    .line 4389
    .local v2, "conversationId":Ljava/lang/String;
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->setConversationId(Ljava/lang/String;)V

    .line 4390
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 4391
    move-object v3, v2

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v3

    .line 4390
    :goto_0
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->setContributionId(Ljava/lang/String;)V

    .line 4393
    .end local v2    # "conversationId":Ljava/lang/String;
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;->RESTARTING_WITH_NEW_ID:Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;

    .line 4397
    :cond_2
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 4398
    .local v2, "removedParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v4

    .line 4399
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 4398
    invoke-interface {v3, v4, v5}, Lcom/sec/internal/ims/im/IGetter;->getOwnUris(ILcom/sec/ims/util/ImsUri;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/util/ImsUri;

    .line 4400
    .local v4, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->getParticipant(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImParticipant;

    move-result-object v5

    .line 4401
    .local v5, "p":Lcom/sec/internal/ims/im/ImParticipant;
    if-eqz v5, :cond_3

    .line 4402
    sget-object v6, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImParticipant;->setStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    .line 4403
    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4405
    .end local v4    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v5    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    :cond_3
    goto :goto_2

    .line 4406
    :cond_4
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 4407
    sget-object v3, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "restartSession: remove own uris from participants list"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4408
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v3, p0, v2}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsDeleted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 4411
    :cond_5
    invoke-direct {p0, v0, v1, p1}, Lcom/sec/internal/ims/im/ImSession;->onStartSession(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/event/ImSessionInfo$StartingReason;Z)V

    .line 4412
    return-void
.end method

.method private sendAggregatedDisplayReport()V
    .locals 20

    .line 6227
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 6228
    .local v1, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 6230
    .local v2, "prefUri":Lcom/sec/ims/util/ImsUri;
    sget-object v3, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "sendAggregatedDisplayReport : messages = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 6233
    if-eqz v2, :cond_0

    sget-object v3, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v2, v3}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 6234
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v4, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 6235
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 6234
    invoke-virtual {v3, v4, v5, v6}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 6237
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v3

    .line 6238
    .local v15, "imdnDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v3

    .line 6239
    .local v14, "imdnSendingMessageas":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :goto_0
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 6240
    iget-object v3, v0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 6241
    .local v3, "m":Lcom/sec/internal/ims/im/MessageBase;
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/MessageBase;->getNewImdnData(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;

    move-result-object v4

    invoke-interface {v15, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6242
    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6243
    .end local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_0

    .line 6244
    :cond_1
    new-instance v16, Lcom/sec/internal/ims/im/event/SendImdnParams;

    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    iget-object v6, v0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    .line 6245
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v9

    const/16 v3, 0x400

    .line 6246
    invoke-virtual {v0, v3, v14}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v10

    .line 6247
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getDeviceId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v17

    new-instance v18, Ljava/util/Date;

    invoke-direct/range {v18 .. v18}, Ljava/util/Date;-><init>()V

    move-object/from16 v3, v16

    move-object v12, v1

    move-object v13, v15

    move-object/from16 v19, v14

    .end local v14    # "imdnSendingMessageas":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    .local v19, "imdnSendingMessageas":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    move/from16 v14, v17

    move-object/from16 v17, v15

    .end local v15    # "imdnDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;>;"
    .local v17, "imdnDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/event/SendImdnParams$ImdnData;>;"
    move-object/from16 v15, v18

    invoke-direct/range {v3 .. v15}, Lcom/sec/internal/ims/im/event/SendImdnParams;-><init>(Ljava/lang/Object;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/List;ZLjava/util/Date;)V

    .line 6249
    .local v3, "params":Lcom/sec/internal/ims/im/event/SendImdnParams;
    iget-object v4, v0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IImServiceInterface;->sendDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V

    .line 6250
    return-void
.end method

.method private setRevokeTimer(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 7
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 6099
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6100
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsRevokeTimerRunning:Z

    const-string/jumbo v1, "setRevokeTimer() : msg id : "

    if-nez v0, :cond_0

    .line 6101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " time : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getChatRevokeTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6102
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsRevokeTimerRunning:Z

    .line 6103
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    .line 6104
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x423

    .line 6105
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 6106
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getChatRevokeTimer()I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    .line 6103
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    goto :goto_0

    .line 6108
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " aleady timer running"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6110
    :goto_0
    return-void
.end method

.method private shouldCloseSession(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 1
    .param p1, "mReason"    # Lcom/sec/internal/ims/im/ImError;

    .line 2149
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImError;

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImError;

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/ImError;

    if-eq p1, v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ImError;->MSRP_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/ImError;

    if-ne p1, v0, :cond_0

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

.method private shouldRestartSessionWithNewID(Lcom/sec/internal/ims/im/ImError;)Z
    .locals 4
    .param p1, "error"    # Lcom/sec/internal/ims/im/ImError;

    .line 3812
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 3813
    return v1

    .line 3816
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    .line 3823
    return v1

    .line 3820
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->SIMPLE_IM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-ne v0, v3, :cond_2

    move v1, v2

    :cond_2
    return v1
.end method

.method private startSessionEstablishmentTimer(Ljava/lang/Object;)V
    .locals 5
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 1888
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "session_establish_timer"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 1889
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-eq v0, v2, :cond_0

    .line 1890
    const-string v0, "Stack response timer starts"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1891
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1892
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v2, 0x40b

    invoke-virtual {v0, v2, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1893
    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iget v2, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 1894
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->intSetting(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    .line 1893
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 1896
    :cond_0
    return-void
.end method

.method private transitionToProperState()V
    .locals 5

    .line 5816
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 5818
    .local v0, "list":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mImSessionInfoList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 5819
    .local v2, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "transitionToProperState : ImSessionInfo = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5820
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v3

    if-nez v3, :cond_0

    .line 5821
    iget-object v3, v2, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mState:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5823
    .end local v2    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_0
    goto :goto_0

    .line 5825
    :cond_1
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 5826
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedState:Lcom/sec/internal/ims/util/State;

    .local v1, "state":Lcom/sec/internal/ims/util/IState;
    goto :goto_2

    .line 5827
    .end local v1    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 5828
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedState:Lcom/sec/internal/ims/util/State;

    .restart local v1    # "state":Lcom/sec/internal/ims/util/IState;
    goto :goto_2

    .line 5829
    .end local v1    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 5830
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    .line 5833
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 5834
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosingState:Lcom/sec/internal/ims/util/State;

    .restart local v1    # "state":Lcom/sec/internal/ims/util/IState;
    goto :goto_2

    .line 5836
    .end local v1    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_5
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedState:Lcom/sec/internal/ims/util/State;

    .restart local v1    # "state":Lcom/sec/internal/ims/util/IState;
    goto :goto_2

    .line 5832
    .end local v1    # "state":Lcom/sec/internal/ims/util/IState;
    :cond_6
    :goto_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mStartingState:Lcom/sec/internal/ims/util/State;

    .line 5839
    .restart local v1    # "state":Lcom/sec/internal/ims/util/IState;
    :goto_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v2

    if-eq v1, v2, :cond_7

    .line 5840
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->transitionTo(Lcom/sec/internal/ims/util/IState;)V

    .line 5842
    :cond_7
    return-void
.end method

.method private triggerCapability(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/ims/options/CapabilityRefreshType;)V
    .locals 3
    .param p1, "p"    # Lcom/sec/internal/ims/im/ImParticipant;
    .param p2, "type"    # Lcom/sec/ims/options/CapabilityRefreshType;

    .line 1942
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 1943
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 1944
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    if-eqz v0, :cond_0

    .line 1945
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v1, p2, v2}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    .line 1947
    :cond_0
    return-void
.end method

.method private triggerCapex()V
    .locals 12

    .line 1902
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "triggerCapex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1903
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsTriggeredCapex:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 1907
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsTriggeredCapex:Z

    .line 1909
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 1910
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 1913
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 1914
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v0, :cond_1

    sget-object v2, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    .line 1915
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneId(Ljava/lang/String;)I

    move-result v3

    .line 1914
    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/options/CapabilityRefreshType;I)Lcom/sec/ims/options/Capabilities;

    move-result-object v2

    goto :goto_0

    .line 1915
    :cond_1
    const/4 v2, 0x0

    :goto_0
    nop

    .line 1917
    .local v2, "capx":Lcom/sec/ims/options/Capabilities;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getMsgCapValidityTime()I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    .line 1918
    .local v3, "validityTime":J
    move-wide v5, v3

    .line 1920
    .local v5, "timeGap":J
    if-eqz v2, :cond_2

    .line 1921
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    .line 1922
    .local v7, "current":Ljava/util/Date;
    invoke-virtual {v7}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    sub-long v5, v8, v10

    .line 1923
    cmp-long v8, v5, v3

    if-ltz v8, :cond_2

    .line 1924
    move-wide v5, v3

    .line 1928
    .end local v7    # "current":Ljava/util/Date;
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EVENT_SEND_ISCOMPOSING_NOTIFICATION. TimeGap is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1930
    const/16 v7, 0x419

    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    .line 1931
    invoke-virtual {p0, v7}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {p0, v7, v5, v6}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 1932
    return-void

    .line 1904
    .end local v0    # "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v2    # "capx":Lcom/sec/ims/options/Capabilities;
    .end local v3    # "validityTime":J
    .end local v5    # "timeGap":J
    :cond_3
    :goto_1
    return-void
.end method

.method private updateChatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)V
    .locals 1
    .param p1, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 755
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->updateChatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)V

    .line 756
    return-void
.end method

.method private updateSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo;)V
    .locals 2
    .param p1, "info"    # Lcom/sec/internal/ims/im/event/ImSessionInfo;

    .line 595
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->setRawHandle(Ljava/lang/Object;)V

    .line 596
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mContributionId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->setContributionId(Ljava/lang/String;)V

    .line 597
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mConversationId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->setConversationId(Ljava/lang/String;)V

    .line 598
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mInReplyToContributionId:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    .line 599
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSdpContentType:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mSdpContentType:Ljava/lang/String;

    .line 600
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mSessionUri:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->setSessionUri(Lcom/sec/ims/util/ImsUri;)V

    .line 601
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mDirection:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->setDirection(Lcom/sec/internal/ims/im/ImDirection;)V

    .line 602
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 603
    return-void
.end method


# virtual methods
.method public abortAllHttpFtOperations()V
    .locals 6

    .line 5235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "abortAllHttpFtOperations :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5237
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 5238
    .local v1, "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v3, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    const/4 v4, 0x2

    if-eqz v3, :cond_0

    .line 5239
    move-object v3, v1

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    if-ne v3, v4, :cond_1

    .line 5240
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "processDeregistration : mPendingMessages FtMessage.getStateId() = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v4, v1

    check-cast v4, Lcom/sec/internal/ims/im/FtMessage;

    .line 5241
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5240
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5242
    move-object v3, v1

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5243
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto :goto_1

    .line 5245
    :cond_0
    instance-of v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-eqz v2, :cond_1

    .line 5246
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v2

    if-ne v2, v4, :cond_1

    .line 5247
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "processDeregistration : mPendingMessages FtMessage.getStateId() = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v3, v1

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    .line 5248
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 5247
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5249
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 5252
    .end local v1    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :cond_1
    :goto_1
    goto :goto_0

    .line 5254
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    monitor-enter v0

    .line 5259
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 5260
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    .line 5261
    .local v3, "m":Lcom/sec/internal/ims/im/FtMessage;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cancel pending file transfer : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5262
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5263
    sget-object v4, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 5259
    .end local v3    # "m":Lcom/sec/internal/ims/im/FtMessage;
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 5265
    .end local v1    # "i":I
    :cond_3
    monitor-exit v0

    .line 5266
    return-void

    .line 5265
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public acceptSession(Z)V
    .locals 2
    .param p1, "explicit"    # Z

    .line 1241
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/16 v1, 0x41e

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1242
    return-void
.end method

.method public addParticipant(Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1483
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1484
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1485
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1486
    :cond_0
    return-void
.end method

.method public addParticipants(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1369
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1370
    const/16 v0, 0x3f9

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 1374
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->startSession()V

    .line 1375
    const/16 v0, 0x3fb

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1377
    :goto_0
    return-void
.end method

.method public attachFile(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 1
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1955
    const/16 v0, 0x3f4

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1956
    return-void
.end method

.method public cancelInProgressMessages(ZLcom/sec/internal/ims/im/ImError;Z)V
    .locals 6
    .param p1, "isFallback"    # Z
    .param p2, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p3, "isFtWifi"    # Z

    .line 5321
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 5322
    .local v1, "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v2, v1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v2, :cond_4

    .line 5323
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/ImMessage;

    .line 5324
    .local v2, "imMsg":Lcom/sec/internal/ims/im/ImMessage;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v3, v4, :cond_3

    .line 5325
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v3, v4, :cond_0

    .line 5326
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v3, v4, :cond_3

    :cond_0
    sget-object v3, Lcom/sec/internal/ims/im/ImError;->OUTOFSERVICE:Lcom/sec/internal/ims/im/ImError;

    if-eq p2, v3, :cond_3

    .line 5328
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cancelInProgressMessages : mark msg failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5329
    if-eqz p1, :cond_2

    .line 5330
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 5331
    const-string v3, "cancelInProgressMessages : no fallback in case of chatbots"

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5332
    sget-object v3, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 5333
    invoke-static {p2, v3}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 5332
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/ImMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto :goto_1

    .line 5336
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/im/ImError;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 5337
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 5336
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/ImMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto :goto_1

    .line 5342
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 5343
    invoke-static {p2, v3}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 5342
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/ImMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 5347
    .end local v2    # "imMsg":Lcom/sec/internal/ims/im/ImMessage;
    :cond_3
    :goto_1
    goto/16 :goto_3

    :cond_4
    instance-of v2, v1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    const-string v3, "cancelInProgressMessages : mPendingMessages FtMessage.getStateId() = "

    const/4 v4, 0x2

    if-eqz v2, :cond_9

    .line 5348
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    .line 5349
    .local v2, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v5

    if-ne v5, v4, :cond_6

    .line 5350
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5351
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5350
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5352
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5353
    if-eqz p3, :cond_5

    .line 5354
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->WIFI_DISCONNECTED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto/16 :goto_2

    .line 5356
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto/16 :goto_2

    .line 5358
    :cond_6
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_b

    .line 5359
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v3, v4, :cond_b

    .line 5360
    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/ChatbotUriUtil;->hasChatbotUri(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 5361
    :cond_7
    sget-object v3, Lcom/sec/internal/ims/im/ImError;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 5362
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 5361
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/FtMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto :goto_2

    .line 5366
    :cond_8
    sget-object v3, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 5367
    invoke-static {p2, v3}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v5, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 5366
    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/im/FtMessage;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    goto :goto_2

    .line 5371
    .end local v2    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_9
    instance-of v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-eqz v2, :cond_b

    .line 5372
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    .line 5373
    .restart local v2    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v5

    if-ne v5, v4, :cond_c

    .line 5374
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5375
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5374
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5376
    if-eqz p3, :cond_a

    .line 5377
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->WIFI_DISCONNECTED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto :goto_3

    .line 5379
    :cond_a
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto :goto_3

    .line 5371
    .end local v2    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_b
    :goto_2
    nop

    .line 5383
    .end local v1    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :cond_c
    :goto_3
    goto/16 :goto_0

    .line 5384
    :cond_d
    return-void
.end method

.method public cancelPendingFilesInQueue()V
    .locals 5

    .line 5390
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    monitor-enter v0

    .line 5395
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 5396
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    .line 5397
    .local v2, "m":Lcom/sec/internal/ims/im/FtMessage;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cancel pending file transfer : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5398
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5399
    sget-object v3, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 5395
    .end local v2    # "m":Lcom/sec/internal/ims/im/FtMessage;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5401
    .end local v1    # "i":I
    :cond_0
    monitor-exit v0

    .line 5402
    return-void

    .line 5401
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public changeGroupAlias(Ljava/lang/String;)V
    .locals 1
    .param p1, "alias"    # Ljava/lang/String;

    .line 1414
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1415
    const/16 v0, 0x41c

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1417
    :cond_0
    return-void
.end method

.method public changeGroupChatIcon(Ljava/lang/String;)V
    .locals 1
    .param p1, "icon_path"    # Ljava/lang/String;

    .line 1403
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1404
    const/16 v0, 0x426

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1406
    :cond_0
    return-void
.end method

.method public changeGroupChatLeader(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1425
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1426
    const/16 v0, 0x412

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1428
    :cond_0
    return-void
.end method

.method public changeGroupChatSubject(Ljava/lang/String;)V
    .locals 1
    .param p1, "subject"    # Ljava/lang/String;

    .line 1397
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1398
    const/16 v0, 0x41a

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1400
    :cond_0
    return-void
.end method

.method public closeSession()V
    .locals 2

    .line 1335
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->getSessionStopReason(Z)Lcom/sec/internal/ims/im/ImSessionStopReason;

    move-result-object v0

    .line 1336
    .local v0, "reason":Lcom/sec/internal/ims/im/ImSessionStopReason;
    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/im/ImSession;->closeSession(ZLcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 1337
    return-void
.end method

.method public closeSession(ZLcom/sec/internal/ims/im/ImSessionStopReason;)V
    .locals 2
    .param p1, "reuse"    # Z
    .param p2, "closeReason"    # Lcom/sec/internal/ims/im/ImSessionStopReason;

    .line 1346
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->updateIsReusable(Z)V

    .line 1348
    sget-object v0, Lcom/sec/internal/ims/im/ImSessionStopReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    if-ne p2, v0, :cond_0

    .line 1349
    const/4 v0, 0x1

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->forceCancelFt(ZLcom/sec/internal/ims/im/CancelReason;)V

    .line 1351
    :cond_0
    const/16 v0, 0x3f6

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1352
    return-void
.end method

.method public deleteParticipant(Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1494
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1495
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1496
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1497
    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .line 5915
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 5916
    return v0

    .line 5918
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 5919
    return v1

    .line 5921
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 5922
    return v1

    .line 5924
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 5925
    .local v2, "other":Lcom/sec/internal/ims/im/ImSession;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    if-nez v3, :cond_4

    .line 5926
    iget-object v3, v2, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    return v0

    .line 5928
    :cond_4
    iget-object v0, v2, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/im/ChatData;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public findFtMessage(Ljava/lang/String;JLjava/lang/String;)Lcom/sec/internal/ims/im/FtMessage;
    .locals 5
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "fileSize"    # J
    .param p4, "fileTransferId"    # Ljava/lang/String;

    .line 5182
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5183
    invoke-static {p4}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5185
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 5186
    .local v1, "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v2, v1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v2, :cond_0

    .line 5187
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    .line 5188
    .local v2, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 5189
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v3

    cmp-long v3, p2, v3

    if-nez v3, :cond_0

    .line 5190
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getFileTransferId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 5191
    return-object v2

    .line 5194
    .end local v1    # "m":Lcom/sec/internal/ims/im/MessageBase;
    .end local v2    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    :cond_0
    goto :goto_0

    .line 5195
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public forceCancelFt(ZLcom/sec/internal/ims/im/CancelReason;)V
    .locals 1
    .param p1, "cancelPending"    # Z
    .param p2, "cancelReason"    # Lcom/sec/internal/ims/im/CancelReason;

    .line 5276
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/sec/internal/ims/im/ImSession;->forceCancelFt(ZLcom/sec/internal/ims/im/CancelReason;Z)V

    .line 5277
    return-void
.end method

.method public forceCancelFt(ZLcom/sec/internal/ims/im/CancelReason;Z)V
    .locals 4
    .param p1, "cancelPending"    # Z
    .param p2, "cancelReason"    # Lcom/sec/internal/ims/im/CancelReason;
    .param p3, "exceptCancel"    # Z

    .line 5289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "forceCancelFt :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5292
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 5293
    .local v1, "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v2, v1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v2, :cond_1

    .line 5294
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    .line 5295
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "forceCancelFt : mPendingMessages FtMessage.getStateId() = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v3, v1

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    .line 5296
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 5295
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5297
    instance-of v2, v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-nez v2, :cond_0

    .line 5298
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5299
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto :goto_1

    .line 5301
    :cond_0
    if-nez p3, :cond_1

    .line 5302
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 5306
    .end local v1    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :cond_1
    :goto_1
    goto :goto_0

    .line 5308
    :cond_2
    if-eqz p1, :cond_3

    .line 5309
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->cancelPendingFilesInQueue()V

    .line 5311
    :cond_3
    return-void
.end method

.method public forceCloseSession()V
    .locals 1

    .line 1358
    const/16 v0, 0x409

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1359
    return-void
.end method

.method public getChatData()Lcom/sec/internal/ims/im/ChatData;
    .locals 1

    .line 615
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    return-object v0
.end method

.method public getChatId()Ljava/lang/String;
    .locals 1

    .line 624
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    return-object v0
.end method

.method public getChatStateId()I
    .locals 1

    .line 660
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData$State;->getId()I

    move-result v0

    return v0
.end method

.method public getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;
    .locals 1

    .line 746
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v0

    return-object v0
.end method

.method public getComposingActiveUris()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 1516
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingActiveUris:Ljava/util/Set;

    return-object v0
.end method

.method public getContributionId()Ljava/lang/String;
    .locals 1

    .line 822
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getContributionId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getConversationId()Ljava/lang/String;
    .locals 1

    .line 1033
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentSessionState()Lcom/sec/internal/ims/util/IState;
    .locals 1

    .line 1203
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    return-object v0
.end method

.method public getDetailedState()Lcom/sec/internal/ims/im/ImSession$SessionState;
    .locals 2

    .line 1194
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDetailedStateMap:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession$SessionState;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    .line 794
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getDirection()Lcom/sec/internal/ims/im/ImDirection;
    .locals 1

    .line 1060
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    return-object v0
.end method

.method public getFtCompleteCallback()Landroid/os/Message;
    .locals 1

    .line 6061
    const/16 v0, 0x404

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public getIconData()Lcom/sec/internal/ims/im/ImIconData;
    .locals 1

    .line 772
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v0

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 651
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getId()I

    move-result v0

    return v0
.end method

.method public getImSessionClosedEvent()Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;
    .locals 1

    .line 905
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedEvent:Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    return-object v0
.end method

.method public getInReplyToContributionId()Ljava/lang/String;
    .locals 1

    .line 1051
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    return-object v0
.end method

.method public getInitiator()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 1474
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInitiator:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getInitiatorAlias()Ljava/lang/String;
    .locals 1

    .line 781
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInitiatorAlias:Ljava/lang/String;

    return-object v0
.end method

.method public getIsTokenUsed()Z
    .locals 1

    .line 785
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsTokenUsed:Z

    return v0
.end method

.method public getMaxParticipantsCount()I
    .locals 1

    .line 989
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getMaxParticipantsCount()I

    move-result v0

    return v0
.end method

.method public getNeedToRevokeMessages()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 6129
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    return-object v0
.end method

.method public getOwnImsi()Ljava/lang/String;
    .locals 1

    .line 642
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOwnPhoneNum()Ljava/lang/String;
    .locals 1

    .line 633
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getOwnPhoneNum()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getParticipant(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImParticipant;
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 937
    if-eqz p1, :cond_0

    .line 938
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant;

    return-object v0

    .line 940
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getParticipants()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;"
        }
    .end annotation

    .line 914
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getParticipantsSize()I
    .locals 1

    .line 967
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    return v0
.end method

.method public getParticipantsString()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 923
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 924
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 925
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 926
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 927
    :cond_0
    return-object v0
.end method

.method public getParticipantsUri()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 958
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method protected getPhoneId()I
    .locals 3

    .line 699
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimSlotPriority()I

    move-result v0

    .line 700
    .local v0, "mDefaultPhoneId":I
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneId(Ljava/lang/String;)I

    move-result v1

    .line 701
    .local v1, "phoneId":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    return v2
.end method

.method public getPreferredLineUri()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 1156
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getPreferredUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    return-object v0
.end method

.method public getRemoteUri()Lcom/sec/ims/util/ImsUri;
    .locals 2

    .line 976
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 977
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/util/ImsUri;

    return-object v0

    .line 980
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRequestMessageId()Ljava/lang/String;
    .locals 1

    .line 949
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mRequestMessageId:Ljava/lang/String;

    return-object v0
.end method

.method public getSdpContentType()Ljava/lang/String;
    .locals 1

    .line 1007
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mSdpContentType:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceId()Ljava/lang/String;
    .locals 1

    .line 1165
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    return-object v0
.end method

.method public getSessionUri()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 878
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    return-object v0
.end method

.method public getSubject()Ljava/lang/String;
    .locals 1

    .line 764
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getSubject()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;
    .locals 1

    .line 768
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v0

    return-object v0
.end method

.method public getThreadId()I
    .locals 1

    .line 998
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mThreadId:I

    return v0
.end method

.method public getUserAlias()Ljava/lang/String;
    .locals 2

    .line 803
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getUserAlias()Ljava/lang/String;

    move-result-object v0

    .line 804
    .local v0, "alias":Ljava/lang/String;
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->dropUnsupportedCharacter(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    return-object v1
.end method

.method public handleSendingStateRevokeMessages()V
    .locals 1

    .line 6202
    const/16 v0, 0x425

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(I)V

    .line 6203
    return-void
.end method

.method public hasImSessionInfo(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 1147
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 4

    .line 5901
    const/16 v0, 0x1f

    .line 5902
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 5903
    .local v1, "result":I
    mul-int v2, v0, v1

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 5904
    .end local v1    # "result":I
    .local v2, "result":I
    return v2
.end method

.method public isAutoAccept()Z
    .locals 2

    .line 5961
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 5962
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "force_auto_accept"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5963
    const/4 v0, 0x1

    return v0

    .line 5966
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5967
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isAutAcceptGroupChat()Z

    move-result v0

    return v0

    .line 5969
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isAutAccept()Z

    move-result v0

    return v0
.end method

.method public isAutoRejoinSession()Z
    .locals 3

    .line 1975
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isGroupChatAutoRejoin()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 1976
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    .line 1977
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1978
    :cond_0
    return v1

    .line 1979
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_VOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 1980
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v2, "support_auto_rejoin_for_bye"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1981
    return v1

    .line 1983
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 850
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_MANY_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-eq v0, v1, :cond_1

    if-eqz p1, :cond_0

    .line 851
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->isBroadcastMsg()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 850
    :goto_1
    return v0
.end method

.method public isChatbotManualAcceptUsed()Z
    .locals 2

    .line 719
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->isChatbotRole()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getPhoneId()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "use_chatbot_manualaccept"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mInitiator:Lcom/sec/ims/util/ImsUri;

    if-eqz v0, :cond_0

    .line 720
    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->getUriType()Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v0

    sget-object v1, Lcom/sec/ims/util/ImsUri$UriType;->SIP_URI:Lcom/sec/ims/util/ImsUri$UriType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 719
    :goto_0
    return v0
.end method

.method public isChatbotRole()Z
    .locals 1

    .line 710
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->isChatbotRole()Z

    move-result v0

    return v0
.end method

.method public isEmptySession()Z
    .locals 1

    .line 5988
    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    .line 5989
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->hasImSessionInfo(Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 5988
    :goto_0
    return v0
.end method

.method public isEstablishedState()Z
    .locals 2

    .line 5979
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mEstablishedState:Lcom/sec/internal/ims/util/State;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isGroupChat()Z
    .locals 1

    .line 688
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->isGroupChat()Z

    move-result v0

    return v0
.end method

.method public isMuted()Z
    .locals 1

    .line 813
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->isMuted()Z

    move-result v0

    return v0
.end method

.method public isRejoinable()Z
    .locals 1

    .line 1128
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isReusable()Z
    .locals 1

    .line 1119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ChatData;->isReusable()Z

    move-result v0

    return v0
.end method

.method public isTimerExpired()Z
    .locals 1

    .line 6095
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsTimerExpired:Z

    return v0
.end method

.method public messageRevocationRequest(Ljava/util/List;ZI)V
    .locals 6
    .param p2, "userSelectResult"    # Z
    .param p3, "userSelectType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;ZI)V"
        }
    .end annotation

    .line 6144
    .local p1, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6147
    .local v0, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "messageRevocationRequest() : messageIds : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " userSelectResult : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " userSelectType : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6150
    if-eqz p2, :cond_7

    .line 6151
    const/4 v1, 0x1

    if-eq p3, v1, :cond_2

    const/4 v1, 0x2

    if-eq p3, v1, :cond_0

    goto :goto_2

    .line 6163
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 6164
    .local v2, "id":I
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v3

    .line 6165
    .local v3, "msg":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v4, v3, Lcom/sec/internal/ims/im/FtMessage;

    if-nez v4, :cond_1

    .line 6166
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    if-ne v4, v5, :cond_1

    .line 6167
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 6170
    .end local v2    # "id":I
    :cond_1
    goto :goto_0

    .line 6153
    .end local v3    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 6154
    .restart local v2    # "id":I
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v3

    .line 6155
    .restart local v3    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v4, v3, Lcom/sec/internal/ims/im/ImMessage;

    if-nez v4, :cond_3

    .line 6156
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    if-ne v4, v5, :cond_3

    .line 6157
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 6160
    .end local v2    # "id":I
    :cond_3
    goto :goto_1

    .line 6161
    .end local v3    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_4
    nop

    .line 6173
    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 6174
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->FAILED:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-interface {v1, v2, v0, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onMessageRevocationDone(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImSession;)V

    .line 6176
    :cond_6
    const/16 v1, 0x421

    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    goto :goto_4

    .line 6178
    :cond_7
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 6179
    .restart local v2    # "id":I
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v3

    .line 6180
    .restart local v3    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v3, :cond_8

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    if-ne v4, v5, :cond_8

    .line 6181
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 6183
    .end local v2    # "id":I
    :cond_8
    goto :goto_3

    .line 6184
    .end local v3    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_9
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    .line 6185
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->FAILED:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-interface {v1, v2, v0, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onMessageRevocationDone(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImSession;)V

    .line 6188
    :cond_a
    :goto_4
    return-void
.end method

.method public messageRevocationRequestAll(ZI)V
    .locals 2
    .param p1, "userSelectResult"    # Z
    .param p2, "userSelectType"    # I

    .line 6139
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 6140
    .local v0, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-virtual {p0, v0, p1, p2}, Lcom/sec/internal/ims/im/ImSession;->messageRevocationRequest(Ljava/util/List;ZI)V

    .line 6141
    return-void
.end method

.method public needToUseGroupChatInvitationUI()Z
    .locals 3

    .line 5946
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget v1, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 5947
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/IGetter;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "groupchat_invitationui_used"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 5948
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isAutAcceptGroupChat()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 5950
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 5951
    .local v0, "ret":Z
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "needToUseGroupChatInvitationUI, ChatState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", ret="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5952
    return v0
.end method

.method public onAddParticipants(Landroid/os/Message;)V
    .locals 18
    .param p1, "msg"    # Landroid/os/Message;

    .line 2347
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "onAddParticipants"

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2349
    iget-object v2, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v3, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    new-instance v4, Ljava/util/HashSet;

    iget-object v5, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 2351
    .local v2, "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2352
    .local v3, "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v4, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "normalizedUris="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2354
    const/4 v4, 0x0

    .line 2355
    .local v4, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    .line 2356
    .local v10, "prefUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v10, :cond_0

    sget-object v5, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v10, v5}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 2357
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v6, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 2358
    invoke-virtual {v10}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    .line 2357
    invoke-virtual {v5, v6, v7, v8}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    move-object/from16 v17, v4

    goto :goto_0

    .line 2361
    :cond_0
    move-object/from16 v17, v4

    .end local v4    # "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    .local v17, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    :goto_0
    iget v4, v0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {v0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    const-string/jumbo v5, "use_individual_refer"

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    const/16 v5, 0x3fa

    if-eqz v4, :cond_2

    .line 2362
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/util/ImsUri;

    .line 2363
    .local v6, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 2364
    .local v7, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2365
    invoke-virtual {v0, v5, v7}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    .line 2366
    .local v8, "cb":Landroid/os/Message;
    new-instance v9, Lcom/sec/internal/ims/im/event/AddParticipantsParams;

    iget-object v12, v0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    .line 2367
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v15

    move-object v11, v9

    move-object v13, v7

    move-object v14, v8

    move-object/from16 v16, v17

    invoke-direct/range {v11 .. v16}, Lcom/sec/internal/ims/im/event/AddParticipantsParams;-><init>(Ljava/lang/Object;Ljava/util/List;Landroid/os/Message;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    .line 2368
    .local v9, "params":Lcom/sec/internal/ims/im/event/AddParticipantsParams;
    iget-object v11, v0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v11, v9}, Lcom/sec/internal/ims/im/IImServiceInterface;->addImParticipants(Lcom/sec/internal/ims/im/event/AddParticipantsParams;)V

    .line 2369
    .end local v6    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v8    # "cb":Landroid/os/Message;
    .end local v9    # "params":Lcom/sec/internal/ims/im/event/AddParticipantsParams;
    goto :goto_1

    :cond_1
    goto :goto_2

    .line 2371
    :cond_2
    iget-object v4, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v5, v4}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v11

    .line 2372
    .local v11, "cb":Landroid/os/Message;
    new-instance v12, Lcom/sec/internal/ims/im/event/AddParticipantsParams;

    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    .line 2373
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImSession;->getSubject()Ljava/lang/String;

    move-result-object v8

    move-object v4, v12

    move-object v6, v3

    move-object v7, v11

    move-object/from16 v9, v17

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/im/event/AddParticipantsParams;-><init>(Ljava/lang/Object;Ljava/util/List;Landroid/os/Message;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    .line 2374
    .local v4, "params":Lcom/sec/internal/ims/im/event/AddParticipantsParams;
    iget-object v5, v0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v5, v4}, Lcom/sec/internal/ims/im/IImServiceInterface;->addImParticipants(Lcom/sec/internal/ims/im/event/AddParticipantsParams;)V

    .line 2376
    .end local v4    # "params":Lcom/sec/internal/ims/im/event/AddParticipantsParams;
    .end local v11    # "cb":Landroid/os/Message;
    :goto_2
    return-void
.end method

.method public onAddParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 2
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 2443
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onAddParticipantsFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 2444
    return-void
.end method

.method public onAddParticipantsSucceeded(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 2416
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2417
    .local v0, "insertedParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 2418
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 2419
    .local v3, "normalizedUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v3, :cond_0

    .line 2420
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->getParticipant(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImParticipant;

    move-result-object v4

    .line 2421
    .local v4, "p":Lcom/sec/internal/ims/im/ImParticipant;
    if-nez v4, :cond_0

    .line 2422
    new-instance v5, Lcom/sec/internal/ims/im/ImParticipant;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Status;->INVITED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-direct {v5, v6, v7, v3}, Lcom/sec/internal/ims/im/ImParticipant;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant$Status;Lcom/sec/ims/util/ImsUri;)V

    move-object v4, v5

    .line 2423
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2426
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    :cond_0
    goto :goto_0

    .line 2427
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 2428
    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->updateChatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)V

    .line 2430
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 2431
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v1, p0, v0}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsInserted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 2433
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->onAddParticipantsSucceeded(Ljava/lang/String;Ljava/util/List;)V

    .line 2434
    return-void
.end method

.method public onChangeGroupAliasFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 2
    .param p1, "alias"    # Ljava/lang/String;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 2541
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupAliasFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 2542
    return-void
.end method

.method public onChangeGroupAliasSucceeded(Ljava/lang/String;)V
    .locals 2
    .param p1, "alias"    # Ljava/lang/String;

    .line 2531
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupAliasSucceeded(Ljava/lang/String;Ljava/lang/String;)V

    .line 2532
    return-void
.end method

.method public onChangeGroupChatIcon(Ljava/lang/String;)V
    .locals 3
    .param p1, "icon_path"    # Ljava/lang/String;

    .line 2405
    const/16 v0, 0x427

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 2406
    .local v0, "cb":Landroid/os/Message;
    new-instance v1, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    invoke-direct {v1, v2, p1, v0}, Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;-><init>(Ljava/lang/Object;Ljava/lang/String;Landroid/os/Message;)V

    .line 2407
    .local v1, "params":Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v2, v1}, Lcom/sec/internal/ims/im/IImServiceInterface;->changeGroupChatIcon(Lcom/sec/internal/ims/im/event/ChangeGroupChatIconParams;)V

    .line 2408
    return-void
.end method

.method public onChangeGroupChatIconFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 2
    .param p1, "icon_path"    # Ljava/lang/String;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 2522
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupChatIconFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 2523
    return-void
.end method

.method public onChangeGroupChatIconSuccess(Ljava/lang/String;)V
    .locals 2
    .param p1, "icon_path"    # Ljava/lang/String;

    .line 2518
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupChatIconSuccess(Ljava/lang/String;Ljava/lang/String;)V

    .line 2519
    return-void
.end method

.method public onChangeGroupChatLeaderFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 2
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 2495
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupChatLeaderFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 2496
    return-void
.end method

.method public onChangeGroupChatLeaderSucceeded(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 2486
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupChatLeaderSucceeded(Ljava/lang/String;Ljava/util/List;)V

    .line 2487
    return-void
.end method

.method public onChangeGroupChatSubjectFailed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 2
    .param p1, "subject"    # Ljava/lang/String;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 2514
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupChatSubjectFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 2515
    return-void
.end method

.method public onChangeGroupChatSubjectSucceeded(Ljava/lang/String;)V
    .locals 2
    .param p1, "subject"    # Ljava/lang/String;

    .line 2504
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->onChangeGroupChatSubjectSucceeded(Ljava/lang/String;Ljava/lang/String;)V

    .line 2505
    return-void
.end method

.method public onRemoveParticipants(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 2384
    const-string v0, "onRemoveParticipants"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 2386
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v1, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    new-instance v2, Ljava/util/HashSet;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 2388
    .local v0, "networkParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2389
    .local v1, "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v2, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "normalizedUris="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2391
    const/4 v2, 0x0

    .line 2392
    .local v2, "networkPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 2393
    .local v3, "prefUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v3, :cond_0

    sget-object v4, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v3, v4}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 2394
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    sget-object v5, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    .line 2395
    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 2394
    invoke-virtual {v4, v5, v6, v7}, Lcom/sec/internal/ims/util/UriGenerator;->getNetworkPreferredUri(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 2398
    :cond_0
    const/16 v4, 0x411

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 2399
    .local v4, "cb":Landroid/os/Message;
    new-instance v5, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    invoke-direct {v5, v6, v1, v4, v2}, Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;-><init>(Ljava/lang/Object;Ljava/util/List;Landroid/os/Message;Lcom/sec/ims/util/ImsUri;)V

    .line 2401
    .local v5, "params":Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mImsService:Lcom/sec/internal/ims/im/IImServiceInterface;

    invoke-interface {v6, v5}, Lcom/sec/internal/ims/im/IImServiceInterface;->removeImParticipants(Lcom/sec/internal/ims/im/event/RemoveParticipantsParams;)V

    .line 2402
    return-void
.end method

.method public onRemoveParticipantsFailed(Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 2
    .param p2, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 2477
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onRemoveParticipantsFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V

    .line 2478
    return-void
.end method

.method public onRemoveParticipantsSucceeded(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 2453
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2454
    .local v0, "deletedParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 2455
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 2456
    .local v3, "normalizedUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v3, :cond_0

    .line 2457
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImSession;->getParticipant(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImParticipant;

    move-result-object v4

    .line 2458
    .local v4, "p":Lcom/sec/internal/ims/im/ImParticipant;
    if-eqz v4, :cond_0

    .line 2459
    sget-object v5, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImParticipant;->setStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    .line 2460
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2463
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    :cond_0
    goto :goto_0

    .line 2464
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 2465
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v1, p0, v0}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsDeleted(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 2467
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->onRemoveParticipantsSucceeded(Ljava/lang/String;Ljava/util/List;)V

    .line 2468
    return-void
.end method

.method public onSendImdnFailed(Lcom/sec/internal/ims/im/event/SendImdnFailedEvent;Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 9
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/SendImdnFailedEvent;
    .param p2, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1656
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSendImdnFailed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1659
    instance-of v0, p2, Lcom/sec/internal/ims/im/ImMessage;

    if-nez v0, :cond_0

    instance-of v0, p2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-eqz v0, :cond_1

    .line 1660
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/SendImdnFailedEvent;->mRawHandle:Ljava/lang/Object;

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionStopReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionStopReason;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImSession;->handleCloseSession(Ljava/lang/Object;Lcom/sec/internal/ims/im/ImSessionStopReason;)V

    .line 1661
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->transitionToProperState()V

    .line 1664
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "send the IMDN via SIP MESSAGE, Message  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1667
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v0

    .line 1668
    .local v0, "current":Lcom/sec/internal/ims/im/NotificationStatus;
    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v0, v1, :cond_3

    .line 1670
    :cond_2
    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v4

    .line 1671
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v5

    const/16 v1, 0x3fe

    .line 1672
    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 1673
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v8

    .line 1670
    move-object v2, p2

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/im/MessageBase;->sendDeliveredNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V

    .line 1674
    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v0, v1, :cond_3

    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isRespondDisplay()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1675
    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v4

    .line 1676
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v5

    const/16 v1, 0x400

    .line 1677
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/MessageBase;->toList()Ljava/util/List;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 1678
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v8

    .line 1675
    move-object v2, p2

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/im/MessageBase;->sendDisplayedNotification(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;Ljava/lang/String;Z)V

    .line 1681
    :cond_3
    return-void
.end method

.method public onSendMessageHandleReportFailed(Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 4
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;
    .param p2, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1690
    const/16 v0, 0x3ec

    invoke-virtual {p0, v0, p2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1691
    .local v0, "callback":Landroid/os/Message;
    new-instance v1, Lcom/sec/internal/ims/im/event/SendMessageResult;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mRawHandle:Ljava/lang/Object;

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/SendMessageFailedEvent;->mResult:Lcom/sec/internal/ims/im/event/Result;

    invoke-direct {v1, v2, v3}, Lcom/sec/internal/ims/im/event/SendMessageResult;-><init>(Ljava/lang/Object;Lcom/sec/internal/ims/im/event/Result;)V

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 1693
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1694
    return-void
.end method

.method public onSimRefresh(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 5848
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSimRefresh : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 5849
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 5850
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    .line 5851
    .local v1, "imsi":Ljava/lang/String;
    iget v2, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    if-eq v2, p1, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 5852
    sget-object v2, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "update previous phoneId : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "to :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 5853
    iput p1, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 5855
    :cond_0
    return-void
.end method

.method public processCancelMessages(ZLcom/sec/internal/ims/im/ImError;Z)V
    .locals 2
    .param p1, "isFallback"    # Z
    .param p2, "error"    # Lcom/sec/internal/ims/im/ImError;
    .param p3, "isFtWifi"    # Z

    .line 5314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "processCancelMessages :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5315
    if-nez p2, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/ImError;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/ImError;

    goto :goto_0

    :cond_0
    move-object v0, p2

    .line 5316
    .local v0, "imError":Lcom/sec/internal/ims/im/ImError;
    :goto_0
    invoke-virtual {p0, p1, v0, p3}, Lcom/sec/internal/ims/im/ImSession;->cancelInProgressMessages(ZLcom/sec/internal/ims/im/ImError;Z)V

    .line 5317
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->cancelPendingFilesInQueue()V

    .line 5318
    return-void
.end method

.method public processDeregistration(Lcom/sec/ims/ImsRegistration;)V
    .locals 6
    .param p1, "regiInfo"    # Lcom/sec/ims/ImsRegistration;

    .line 5202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "processDeregistration :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5203
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->forceCloseSession()V

    .line 5205
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isMsgRevocationSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 5206
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5207
    .local v0, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 5208
    .local v2, "id":I
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/im/IGetter;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v3

    .line 5209
    .local v3, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENT:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    if-ne v4, v5, :cond_0

    .line 5210
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 5211
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->stopMsgRevokeOperationTimer(Ljava/lang/String;)V

    .line 5213
    .end local v2    # "id":I
    .end local v3    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_0
    goto :goto_0

    .line 5214
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SUCCESS:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-interface {v1, v2, v0, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onMessageRevocationDone(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImSession;)V

    .line 5216
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsRevokeTimerRunning:Z

    .line 5217
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 5218
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v1

    const/16 v2, 0x423

    .line 5219
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 5218
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 5221
    .end local v0    # "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_2
    const/4 v0, 0x0

    .line 5222
    .local v0, "isFtWifi":Z
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getRegiRat()I

    move-result v1

    const/16 v2, 0x12

    if-ne v1, v2, :cond_3

    .line 5223
    invoke-virtual {p1}, Lcom/sec/ims/ImsRegistration;->getPhoneId()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    const-string v2, "cancel_ft_wifi_disconnected"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 5224
    const/4 v0, 0x1

    .line 5226
    :cond_3
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lcom/sec/internal/ims/im/ImSession;->processCancelMessages(ZLcom/sec/internal/ims/im/ImError;Z)V

    .line 5227
    return-void
.end method

.method public processIncomingSession(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;)V
    .locals 1
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;

    .line 1223
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 1224
    iget-object v0, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->acquireWakeLock(Ljava/lang/Object;)V

    .line 1226
    iget-boolean v0, p1, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsDeferred:Z

    if-eqz v0, :cond_0

    .line 1227
    const/16 v0, 0x3f2

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 1229
    :cond_0
    const/16 v0, 0x3f0

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1233
    :cond_1
    :goto_0
    return-void
.end method

.method public processPendingFtHttp(I)V
    .locals 7
    .param p1, "phoneId"    # I

    .line 1753
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1754
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    :goto_0
    iput-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    .line 1755
    const-string/jumbo v1, "processPendingFtHttp"

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1756
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 1757
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v1, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V

    .line 1759
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1760
    .local v1, "orderedPendingMessages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 1761
    .local v3, "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getOwnIMSI()Ljava/lang/String;

    move-result-object v4

    .line 1762
    .local v4, "ownImsi":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IMSI of SIM sent this message = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1763
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IMSI of current SIM = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1764
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1765
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "current status of this message = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1766
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v5, v6, :cond_1

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v5, v6, :cond_3

    .line 1767
    :cond_1
    const-string v5, "change status of this pending message to FAILED"

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1768
    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/im/MessageBase;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    goto :goto_2

    .line 1770
    :cond_2
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1771
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1773
    .end local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    .end local v4    # "ownImsi":Ljava/lang/String;
    :cond_3
    :goto_2
    goto/16 :goto_1

    .line 1774
    :cond_4
    sget-object v2, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$468WbHuLDUjcWjW_Y5XutMTy3cY;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$ImSession$468WbHuLDUjcWjW_Y5XutMTy3cY;

    invoke-interface {v1, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 1781
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 1782
    .restart local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v4, v3, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v4, :cond_5

    .line 1783
    move-object v4, v3

    check-cast v4, Lcom/sec/internal/ims/im/FtMessage;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->processPendingFtMessage(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1785
    .end local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :cond_5
    goto :goto_3

    .line 1786
    :cond_6
    return-void
.end method

.method public processPendingMessages(I)V
    .locals 6
    .param p1, "phoneId"    # I

    .line 1720
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1721
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v0, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v1

    :goto_0
    iput-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    .line 1722
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "processPendingMessages phoneId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1723
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 1724
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v1, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V

    .line 1726
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 1727
    .local v1, "orderedPendingMessages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Long;Lcom/sec/internal/ims/im/MessageBase;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1728
    const-string/jumbo v2, "processPendingMessages: ownImsi is not loaded."

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1729
    return-void

    .line 1731
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 1732
    .local v3, "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getOwnIMSI()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1733
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/MessageBase;->updateOwnIMSI(Ljava/lang/String;)V

    .line 1734
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 1735
    :cond_2
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getOwnIMSI()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession;->mOwnImsi:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1736
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getInsertedTimestamp()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1738
    .end local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :cond_3
    :goto_2
    goto :goto_1

    .line 1740
    :cond_4
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 1741
    .restart local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v4, v3, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v4, :cond_5

    .line 1742
    move-object v4, v3

    check-cast v4, Lcom/sec/internal/ims/im/ImMessage;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->processPendingImMessage(Lcom/sec/internal/ims/im/ImMessage;)V

    goto :goto_4

    .line 1743
    :cond_5
    instance-of v4, v3, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v4, :cond_6

    .line 1744
    move-object v4, v3

    check-cast v4, Lcom/sec/internal/ims/im/FtMessage;

    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->processPendingFtMessage(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1746
    .end local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :cond_6
    :goto_4
    goto :goto_3

    .line 1747
    :cond_7
    return-void
.end method

.method public processPendingNotifications(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;)V"
        }
    .end annotation

    .line 1794
    .local p1, "pendingNotifications":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 1795
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "use_aggregation_readmessages"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1796
    .local v0, "isUpAggregation":Z
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isRespondDisplay()Z

    move-result v1

    .line 1798
    .local v1, "isRespondDisplay":Z
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1799
    .local v2, "orderedMessages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    sget-object v3, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$ImSession$DZEmZaLK3Hnbeo8BJdu2YAa270s;

    invoke-interface {v2, v3}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 1807
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1808
    .local v3, "deliveryNotifications":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/MessageBase;

    .line 1809
    .local v5, "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v6, v7, :cond_3

    .line 1810
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v6

    .line 1811
    .local v6, "current":Lcom/sec/internal/ims/im/NotificationStatus;
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getDesiredNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v7

    .line 1813
    .local v7, "desired":Lcom/sec/internal/ims/im/NotificationStatus;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "sendDispositionNotification current : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " desired : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1815
    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v7, v8, :cond_1

    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v6, v8, :cond_1

    .line 1817
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1818
    :cond_1
    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v7, v8, :cond_3

    .line 1819
    sget-object v8, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/im/MessageBase;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 1820
    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v6, v8, :cond_2

    if-eqz v1, :cond_2

    .line 1821
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v8, v5}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1822
    :cond_2
    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v6, v8, :cond_3

    .line 1823
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1824
    if-eqz v1, :cond_3

    .line 1825
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v8, v5}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 1830
    .end local v5    # "m":Lcom/sec/internal/ims/im/MessageBase;
    .end local v6    # "current":Lcom/sec/internal/ims/im/NotificationStatus;
    .end local v7    # "desired":Lcom/sec/internal/ims/im/NotificationStatus;
    :cond_3
    :goto_2
    goto :goto_1

    .line 1832
    :cond_4
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/MessageBase;

    .line 1833
    .restart local v5    # "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/ImSession;->sendDeliveredNotification(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1834
    .end local v5    # "m":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_3

    .line 1836
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    .line 1837
    if-eqz v0, :cond_7

    .line 1838
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->pollLast()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    .line 1839
    .local v4, "lastMsg":Lcom/sec/internal/ims/im/MessageBase;
    :goto_4
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    .line 1840
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/MessageBase;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->onSendDisplayedNotificationDone()V

    goto :goto_4

    .line 1842
    :cond_6
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v5, v4}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 1844
    .end local v4    # "lastMsg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_7
    const/16 v4, 0x3ff

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1846
    :cond_8
    return-void
.end method

.method public processRejoinGCSession()V
    .locals 2

    .line 1962
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->isGroupChatAutoRejoin()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    .line 1963
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_INVOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    .line 1964
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1965
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "processRejoinGCSession : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1966
    const/16 v0, 0x417

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 1967
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isRejoinable()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/sec/internal/ims/im/ChatData$State;->CLOSED_VOLUNTARILY:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isChatState(Lcom/sec/internal/ims/im/ChatData$State;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 1968
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "support_auto_rejoin_for_bye"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1969
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "processRejoinGCSession for bye : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1970
    const/16 v0, 0x41f

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1972
    :cond_2
    :goto_0
    return-void
.end method

.method public readMessages(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1595
    .local p1, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 1598
    .local v0, "displayedTimestamp":Ljava/lang/Long;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->isAggrImdnSupported()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 1599
    .local v1, "isAggregation":Z
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-nez v4, :cond_1

    iget v4, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 1600
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    const-string/jumbo v5, "use_aggregation_readmessages"

    invoke-interface {v4, v5}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    .line 1602
    .local v2, "isUpAggregation":Z
    :goto_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1604
    .local v3, "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez v1, :cond_2

    if-eqz v2, :cond_3

    .line 1605
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    .line 1606
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1605
    invoke-interface {v4, v5, v6, v0}, Lcom/sec/internal/ims/im/IGetter;->getMessageIdsForDisplayAggregation(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/Long;)Ljava/util/List;

    move-result-object v4

    .line 1607
    .local v4, "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v4, v3}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 1608
    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1611
    .end local v4    # "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_3
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    invoke-interface {v4, v3}, Lcom/sec/internal/ims/im/IGetter;->getMessages(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v4

    .line 1612
    .local v4, "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    sget-object v5, Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$ImSession$T4pc7n02-3jrFkOCdcGQTAiypYg;

    invoke-interface {v4, v5}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 1620
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isRespondDisplay()Z

    move-result v5

    .line 1621
    .local v5, "isRespondDisplay":Z
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/MessageBase;

    .line 1622
    .local v7, "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/MessageBase;->setPreferredLineUri(Lcom/sec/ims/util/ImsUri;)V

    .line 1623
    instance-of v8, v7, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-nez v8, :cond_5

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v8

    sget-object v9, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v8, v9, :cond_4

    goto :goto_3

    .line 1631
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Do not update message with status FAILED: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/sec/internal/ims/im/ImSession;->loge(Ljava/lang/String;)V

    goto :goto_4

    .line 1624
    :cond_5
    :goto_3
    sget-object v8, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/MessageBase;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 1625
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Lcom/sec/internal/ims/im/MessageBase;->updateDisplayedTimestamp(J)V

    .line 1626
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/MessageBase;->isDisplayedNotificationRequired()Z

    move-result v8

    if-eqz v8, :cond_6

    if-eqz v5, :cond_6

    .line 1627
    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/MessageBase;->updateDesiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 1628
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v8, v7}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 1633
    .end local v7    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :cond_6
    :goto_4
    goto :goto_2

    .line 1635
    :cond_7
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a

    .line 1636
    if-eqz v2, :cond_9

    .line 1637
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v6}, Ljava/util/ArrayDeque;->pollLast()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/im/MessageBase;

    .line 1638
    .local v6, "lastMsg":Lcom/sec/internal/ims/im/MessageBase;
    :goto_5
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    .line 1639
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v7}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/MessageBase;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/MessageBase;->onSendDisplayedNotificationDone()V

    goto :goto_5

    .line 1641
    :cond_8
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImSession;->messagesToSendDisplayNotification:Ljava/util/ArrayDeque;

    invoke-virtual {v7, v6}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 1643
    .end local v6    # "lastMsg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_9
    const/16 v6, 0x3ff

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1645
    :cond_a
    return-void
.end method

.method public receiveComposingNotification(Lcom/sec/internal/ims/im/event/ImComposingEvent;)V
    .locals 6
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImComposingEvent;

    .line 1302
    iget v0, p1, Lcom/sec/internal/ims/im/event/ImComposingEvent;->mInterval:I

    if-eqz v0, :cond_0

    .line 1303
    iget v0, p1, Lcom/sec/internal/ims/im/event/ImComposingEvent;->mInterval:I

    iput v0, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingNotificationInterval:I

    .line 1306
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    iget-object v1, p1, Lcom/sec/internal/ims/im/event/ImComposingEvent;->mUri:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 1307
    .local v0, "remoteUri":Lcom/sec/ims/util/ImsUri;
    iget-boolean v1, p1, Lcom/sec/internal/ims/im/event/ImComposingEvent;->mIsComposing:Z

    if-eqz v1, :cond_1

    .line 1308
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingActiveUris:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1309
    const/16 v1, 0x407

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->removeMessages(I)V

    .line 1310
    iget v2, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingNotificationInterval:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(IJ)V

    .line 1312
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->checkAndUpdateSessionTimeout()V

    goto :goto_0

    .line 1314
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingActiveUris:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1316
    :goto_0
    return-void
.end method

.method public receiveConferenceInfo(Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V
    .locals 1
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    .line 1284
    const/16 v0, 0x403

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1285
    return-void
.end method

.method public receiveDeliveryTimeout()V
    .locals 1

    .line 1434
    const/16 v0, 0x420

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1435
    return-void
.end method

.method public receiveGroupChatListConferenceInfo(Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V
    .locals 0
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;

    .line 1293
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->onConferenceInfoUpdated(Lcom/sec/internal/ims/im/event/ImSessionConferenceInfoUpdateEvent;)V

    .line 1294
    return-void
.end method

.method public receiveMessage(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/Object;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "rawHandle"    # Ljava/lang/Object;

    .line 1579
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1580
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/im/ImSession;->getImSessionInfo(Ljava/lang/Object;)Lcom/sec/internal/ims/im/event/ImSessionInfo;

    move-result-object v0

    .line 1581
    .local v0, "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/event/ImSessionInfo;->isSnFSession()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1582
    iget-object v1, v0, Lcom/sec/internal/ims/im/event/ImSessionInfo;->mReceivedMessageIds:Ljava/util/Set;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1585
    .end local v0    # "info":Lcom/sec/internal/ims/im/event/ImSessionInfo;
    :cond_0
    const/16 v0, 0x3ed

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1586
    return-void
.end method

.method public receiveSessionClosed(Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;)V
    .locals 1
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionClosedEvent;

    .line 1275
    const/16 v0, 0x3f8

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1276
    return-void
.end method

.method public receiveSessionEstablished(Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;)V
    .locals 1
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImSessionEstablishedEvent;

    .line 1266
    const/16 v0, 0x3ef

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1267
    return-void
.end method

.method public receiveSlmMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 1
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1702
    const/16 v0, 0x401

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1703
    return-void
.end method

.method public receiveTransfer(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;Z)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "event"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    .param p3, "resume"    # Z

    .line 5498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "receiveTransfer: mProcessingFileTransfer size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    .line 5499
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5498
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5501
    const/16 v0, 0x404

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0, p2, p3}, Lcom/sec/internal/ims/im/FtMessage;->receiveTransfer(Landroid/os/Message;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;Z)V

    .line 5503
    instance-of v0, p1, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v0, :cond_0

    .line 5504
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 5505
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 5506
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->addToProcessingFileTransfer(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 5507
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V

    .line 5510
    :cond_0
    return-void
.end method

.method public reconnectGuardTimerExpired()V
    .locals 1

    .line 6133
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsRevokeTimerRunning:Z

    if-nez v0, :cond_0

    .line 6134
    const/16 v0, 0x423

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(I)V

    .line 6136
    :cond_0
    return-void
.end method

.method public rejectSession()V
    .locals 1

    .line 1248
    const/16 v0, 0x40e

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1249
    return-void
.end method

.method public rejectSession(I)V
    .locals 2
    .param p1, "reason"    # I

    .line 1257
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x40e

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1258
    return-void
.end method

.method public removeMsgFromListForRevoke(Ljava/lang/String;)V
    .locals 1
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 6113
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->removeMsgFromListForRevoke(Ljava/util/Collection;)V

    .line 6114
    return-void
.end method

.method public removeMsgFromListForRevoke(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 6117
    .local p1, "imdnIds":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeMsgFromListForRevoke() : msg imdnId : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6118
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 6119
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/im/ImSessionListener;->removeFromRevokingMessages(Ljava/util/Collection;)V

    .line 6120
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mNeedToRevokeMessages:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6121
    const-string/jumbo v0, "removeMsgFromListForRevoke : list is empty. remove revoke timer"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6122
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImSession;->mIsRevokeTimerRunning:Z

    .line 6123
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    const/16 v1, 0x423

    .line 6124
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 6123
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 6126
    :cond_0
    return-void
.end method

.method public removeParticipants(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1385
    .local p1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1386
    const/16 v0, 0x410

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1389
    :cond_0
    return-void
.end method

.method public restartSession(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "threadId"    # I
    .param p2, "requestMessageId"    # Ljava/lang/String;
    .param p3, "subject"    # Ljava/lang/String;

    .line 1326
    iput p1, p0, Lcom/sec/internal/ims/im/ImSession;->mThreadId:I

    .line 1327
    iput-object p2, p0, Lcom/sec/internal/ims/im/ImSession;->mRequestMessageId:Ljava/lang/String;

    .line 1328
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/im/ImSession;->setSubject(Ljava/lang/String;)V

    .line 1329
    return-void
.end method

.method public resumeTransferFile(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 5457
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5458
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "resumeTransferFile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mProcessingFileTransfer size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    .line 5459
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5458
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5461
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setConversationId(Ljava/lang/String;)V

    .line 5462
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setContributionId(Ljava/lang/String;)V

    .line 5463
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setIsResuming(Z)V

    .line 5464
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setPreferredLineUri(Lcom/sec/ims/util/ImsUri;)V

    .line 5465
    const/16 v0, 0x404

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5466
    instance-of v0, p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v0, :cond_2

    .line 5467
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImSession;->isVoluntaryDeparture()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5468
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    goto :goto_1

    .line 5469
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5470
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->attachFile(Lcom/sec/internal/ims/im/FtMessage;)V

    goto :goto_1

    .line 5472
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    goto :goto_1

    .line 5475
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 5476
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 5477
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->attachFile(Lcom/sec/internal/ims/im/FtMessage;)V

    goto :goto_0

    .line 5479
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    .line 5481
    :goto_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->addToProcessingFileTransfer(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 5482
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V

    goto :goto_1

    .line 5483
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 5484
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->updateQueued()V

    .line 5485
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5488
    :cond_5
    :goto_1
    return-void
.end method

.method public sendComposing(ZI)V
    .locals 2
    .param p1, "isTyping"    # Z
    .param p2, "interval"    # I

    .line 1506
    iput p2, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingNotificationInterval:I

    .line 1507
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/16 v1, 0x3f5

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1508
    return-void
.end method

.method public sendDeliveredNotification(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 1
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2338
    const/16 v0, 0x3fd

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 2339
    return-void
.end method

.method public sendFile(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 5424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendFile::entering .... queue size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 5425
    instance-of v0, p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    const/16 v1, 0x404

    if-eqz v0, :cond_1

    .line 5426
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isFtSms()Z

    move-result v0

    if-nez v0, :cond_0

    .line 5427
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5429
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->sendFile()V

    goto :goto_0

    .line 5431
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5432
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5436
    const/16 v0, 0x40d

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 5437
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImSession;->addToProcessingFileTransfer(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 5438
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v0, p0}, Lcom/sec/internal/ims/im/ImSessionListener;->onProcessingFileTransferChanged(Lcom/sec/internal/ims/im/ImSession;)V

    goto :goto_0

    .line 5439
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    .line 5440
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 5445
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->setFtCompleteCallback(Landroid/os/Message;)V

    .line 5446
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 5449
    :cond_3
    :goto_0
    return-void
.end method

.method public sendImMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1525
    const-string/jumbo v0, "sendImMessage"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1526
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getBody()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1527
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatbotMessagingTech()Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->UNKNOWN:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    if-ne v0, v1, :cond_0

    .line 1528
    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 1529
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v3

    .line 1528
    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->checkChatbotMessagingTech(Lcom/sec/internal/ims/im/ImConfig;ZLjava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->setChatbotMessagingTech(Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;)V

    .line 1531
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatbotMessagingTech()Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->NONE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    if-eq v0, v1, :cond_3

    .line 1532
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendImMessage: ChatbotMessagingTech = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatbotMessagingTech()Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1533
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatbotMessagingTech()Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->NOT_AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    if-ne v0, v1, :cond_1

    .line 1534
    sget-object v0, Lcom/sec/internal/ims/im/ImError;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImError;

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->NONE:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 1535
    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/event/Result;->create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;

    move-result-object v0

    new-instance v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;

    sget-object v2, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;-><init>(Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;)V

    .line 1534
    invoke-virtual {p1, v0, v1}, Lcom/sec/internal/ims/im/MessageBase;->onSendMessageDone(Lcom/sec/internal/ims/im/event/Result;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;)V

    .line 1537
    return-void

    .line 1539
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatbotMessagingTech()Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;->STANDALONE_MESSAGING:Lcom/sec/internal/ims/im/MessageBase$ChatbotMessagingTech;

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->setSlmSvcMsg(Z)V

    .line 1543
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getIsSlmSvcMsg()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1544
    const/16 v0, 0x418

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    goto :goto_1

    .line 1546
    :cond_4
    const/16 v0, 0x3eb

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1553
    :goto_1
    instance-of v0, p1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/sec/internal/ims/im/ImSession;->mPhoneId:I

    .line 1554
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string/jumbo v1, "support_sendmsg_resp_timeout"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1555
    const/16 v0, 0x40a

    .line 1556
    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/im/ImSession;->mSendMessageResponseTimeout:I

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    .line 1555
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 1564
    :cond_5
    instance-of v0, p1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v0, :cond_6

    .line 1565
    const/16 v0, 0x416

    .line 1566
    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/32 v1, 0x493e0

    .line 1565
    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 1570
    :cond_6
    return-void
.end method

.method public setContributionId(Ljava/lang/String;)V
    .locals 1
    .param p1, "contributionId"    # Ljava/lang/String;

    .line 831
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->setContributionId(Ljava/lang/String;)V

    .line 832
    return-void
.end method

.method public setConversationId(Ljava/lang/String;)V
    .locals 1
    .param p1, "conversationId"    # Ljava/lang/String;

    .line 840
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->setConversationId(Ljava/lang/String;)V

    .line 841
    return-void
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0
    .param p1, "deviceId"    # Ljava/lang/String;

    .line 1456
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mDeviceId:Ljava/lang/String;

    .line 1457
    return-void
.end method

.method public setDirection(Lcom/sec/internal/ims/im/ImDirection;)V
    .locals 1
    .param p1, "imDirection"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 1069
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->setDirection(Lcom/sec/internal/ims/im/ImDirection;)V

    .line 1070
    return-void
.end method

.method public setInReplyToContributionId(Ljava/lang/String;)V
    .locals 0
    .param p1, "inReplyToContributionId"    # Ljava/lang/String;

    .line 1042
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    .line 1043
    return-void
.end method

.method public setInitiator(Lcom/sec/ims/util/ImsUri;)V
    .locals 0
    .param p1, "initiator"    # Lcom/sec/ims/util/ImsUri;

    .line 1465
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mInitiator:Lcom/sec/ims/util/ImsUri;

    .line 1466
    return-void
.end method

.method public setInitiatorAlias(Ljava/lang/String;)V
    .locals 0
    .param p1, "alias"    # Ljava/lang/String;

    .line 1443
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mInitiatorAlias:Ljava/lang/String;

    .line 1444
    return-void
.end method

.method public setIsTokenUsed(Z)V
    .locals 0
    .param p1, "isTokenUsed"    # Z

    .line 1447
    iput-boolean p1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsTokenUsed:Z

    .line 1448
    return-void
.end method

.method public setNetworkFallbackMech(Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;)V
    .locals 2
    .param p1, "mech"    # Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 6082
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 6083
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setNetworkFallbackMech: mChatFallbackMech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6084
    return-void
.end method

.method public setNetworkFallbackMech(ZZ)V
    .locals 2
    .param p1, "isMsgFallbackSupported"    # Z
    .param p2, "isMsgRevokeSupported"    # Z

    .line 6066
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NONE:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 6067
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-nez v0, :cond_1

    .line 6068
    if-eqz p1, :cond_0

    .line 6069
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->NETWORK_INTERWORKING:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    goto :goto_0

    .line 6070
    :cond_0
    if-eqz p2, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImConfig;->getChatRevokeTimer()I

    move-result v0

    if-lez v0, :cond_1

    .line 6071
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;->MESSAGE_REVOCATION:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    .line 6074
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setNetworkFallbackMech: isMsgFallbackSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isMsgRevokeSupported="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isGroupChat()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6076
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", getChatRevokeTimer()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mConfig:Lcom/sec/internal/ims/im/ImConfig;

    .line 6077
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImConfig;->getChatRevokeTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mChatFallbackMech="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatFallbackMech:Lcom/sec/internal/ims/im/ImSession$ChatFallbackMech;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6074
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6079
    return-void
.end method

.method public setOwnImsi(Ljava/lang/String;)V
    .locals 1
    .param p1, "ownImsi"    # Ljava/lang/String;

    .line 869
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->setOwnIMSI(Ljava/lang/String;)V

    .line 870
    return-void
.end method

.method public setOwnPhoneNum(Ljava/lang/String;)V
    .locals 1
    .param p1, "ownNum"    # Ljava/lang/String;

    .line 860
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->setOwnPhoneNum(Ljava/lang/String;)V

    .line 861
    return-void
.end method

.method public setRawHandle(Ljava/lang/Object;)V
    .locals 0
    .param p1, "handle"    # Ljava/lang/Object;

    .line 1137
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    .line 1138
    return-void
.end method

.method public setSessionUri(Lcom/sec/ims/util/ImsUri;)V
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    .line 887
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->setSessionUri(Lcom/sec/ims/util/ImsUri;)V

    .line 888
    return-void
.end method

.method public setSubject(Ljava/lang/String;)V
    .locals 1
    .param p1, "subject"    # Ljava/lang/String;

    .line 1016
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->setSubject(Ljava/lang/String;)V

    .line 1017
    return-void
.end method

.method public startMsgRevokeOperationTimer(Ljava/lang/String;)V
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 6191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startMsgRevokeOperationTimer() : imdnId : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6192
    const/16 v0, 0x424

    invoke-virtual {p0, v0, p1}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/16 v1, 0x2710

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/im/ImSession;->sendMessageDelayed(Landroid/os/Message;J)V

    .line 6194
    return-void
.end method

.method public startSession()V
    .locals 1

    .line 1210
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->isBroadcastMsg(Lcom/sec/internal/ims/im/MessageBase;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1211
    const-string v0, "broadcast message just use SLM, should never start session"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 1212
    return-void

    .line 1214
    :cond_0
    const/16 v0, 0x3e9

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->sendMessage(Landroid/os/Message;)V

    .line 1215
    return-void
.end method

.method public stopMsgRevokeOperationTimer(Ljava/lang/String;)V
    .locals 2
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 6197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "stopMsgRevokeOperationTimer() : imdnId : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImSession;->log(Ljava/lang/String;)V

    .line 6198
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x424

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 6199
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 5864
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImSession [mChatData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSdpContentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mSdpContentType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mThreadId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/im/ImSession;->mThreadId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedFeatures="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mSupportedFeatures:Ljava/util/EnumSet;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mInReplyToContributionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mInReplyToContributionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mIsComposing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/ImSession;->mIsComposing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mParticipants="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    .line 5870
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mRawHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mClosedReason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mComposingNotificationInterval="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingNotificationInterval:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mComposingActiveUris="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mComposingActiveUris:Ljava/util/Set;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mProcessingFileTransfer="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mPendingFileTransfer="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", mRequestMessageId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mRequestMessageId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mCurrentMessages="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mCurrentMessages:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mRawHandle:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mServiceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mServiceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mAcceptTypes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mAcceptTypes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mAcceptWrappedTypes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mAcceptWrappedTypes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5864
    return-object v0
.end method

.method public toStringForDump()Ljava/lang/String;
    .locals 2

    .line 5887
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ImSession [conversationId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", chatType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 5888
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mParticipants="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    .line 5889
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    .line 5890
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mClosedReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mClosedReason:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5887
    return-object v0
.end method

.method public updateChatState(Lcom/sec/internal/ims/im/ChatData$State;)V
    .locals 1
    .param p1, "state"    # Lcom/sec/internal/ims/im/ChatData$State;

    .line 669
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->updateState(Lcom/sec/internal/ims/im/ChatData$State;)V

    .line 670
    return-void
.end method

.method public updateIconData(Lcom/sec/internal/ims/im/ImIconData;)V
    .locals 1
    .param p1, "iconData"    # Lcom/sec/internal/ims/im/ImIconData;

    .line 1024
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->updateIconData(Lcom/sec/internal/ims/im/ImIconData;)V

    .line 1025
    return-void
.end method

.method public updateIsChatbotRole(Z)V
    .locals 2
    .param p1, "isChatbotRole"    # Z

    .line 729
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImSession;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 730
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->isChatbotRole()Z

    move-result v1

    if-eq p1, v1, :cond_1

    if-eqz v0, :cond_1

    .line 731
    if-eqz p1, :cond_0

    .line 732
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->addToChatbotRoleUris(Lcom/sec/ims/util/ImsUri;)V

    goto :goto_0

    .line 734
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->removeFromChatbotRoleUris(Lcom/sec/ims/util/ImsUri;)V

    .line 737
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ChatData;->updateIsChatbotRole(Z)V

    .line 738
    return-void
.end method

.method public updateNetworkForPendingMessage(Landroid/net/Network;Landroid/net/Network;)V
    .locals 4
    .param p1, "network"    # Landroid/net/Network;
    .param p2, "ftNetwork"    # Landroid/net/Network;

    .line 5158
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mGetter:Lcom/sec/internal/ims/im/IGetter;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/IGetter;->getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 5159
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    sget-object v1, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateNetworkForPendingMessage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " pended message(s) in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5162
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    .line 5163
    .local v2, "m":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v3, v2, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-nez v3, :cond_1

    instance-of v3, v2, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-eqz v3, :cond_0

    goto :goto_1

    .line 5166
    :cond_0
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    goto :goto_2

    .line 5164
    :cond_1
    :goto_1
    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    .line 5168
    .end local v2    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :goto_2
    goto :goto_0

    .line 5169
    :cond_2
    return-void
.end method

.method public updateParticipantAlias(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 3
    .param p1, "alias"    # Ljava/lang/String;
    .param p2, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 1097
    if-nez p2, :cond_0

    .line 1098
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateParticipantAlias, skipping update"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1099
    return-void

    .line 1102
    :cond_0
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1109
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImSession;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateParticipantAlias, participant alias is up to date"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1103
    :cond_2
    :goto_0
    invoke-virtual {p2, p1}, Lcom/sec/internal/ims/im/ImParticipant;->setUserAlias(Ljava/lang/String;)V

    .line 1104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1105
    .local v0, "updatedParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1106
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v1, p0, v0}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsUpdated(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 1107
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImSession;->mChatId:Ljava/lang/String;

    invoke-interface {v1, v2, p2}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantAliasUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 1108
    .end local v0    # "updatedParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    nop

    .line 1111
    :goto_1
    return-void
.end method

.method public updateParticipantsStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V
    .locals 4
    .param p1, "status"    # Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 1078
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1079
    .local v0, "updatedParticipants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mParticipants:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1080
    .local v2, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v3

    if-eq v3, p1, :cond_0

    .line 1081
    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/im/ImParticipant;->setStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)V

    .line 1082
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1084
    .end local v2    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    :cond_0
    goto :goto_0

    .line 1085
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1086
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImSession;->mListener:Lcom/sec/internal/ims/im/ImSessionListener;

    invoke-interface {v1, p0, v0}, Lcom/sec/internal/ims/im/ImSessionListener;->onParticipantsUpdated(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V

    .line 1088
    :cond_2
    return-void
.end method

.method public updateSubjectData(Lcom/sec/internal/ims/im/ImSubjectData;)V
    .locals 1
    .param p1, "subjectData"    # Lcom/sec/internal/ims/im/ImSubjectData;

    .line 1020
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSession;->mChatData:Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ChatData;->updateSubjectData(Lcom/sec/internal/ims/im/ImSubjectData;)V

    .line 1021
    return-void
.end method

.method public updateUriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)V
    .locals 0
    .param p1, "uriGenerator"    # Lcom/sec/internal/ims/util/UriGenerator;

    .line 5937
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSession;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 5938
    return-void
.end method
